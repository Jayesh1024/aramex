from google.cloud import bigquery
from google.cloud import storage
from datetime import date, timedelta, datetime, timezone
import traceback
import logging

from airflow.models import Variable
from airflow.providers.google.common.hooks.base_google import GoogleBaseHook


# â”€â”€ config table constants â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
CONFIG_TABLE = "bq_tb_oceania_incremental_table_metadata"  
AUDIT_SP     = "sp_update_oceania_audit_log"

logger = logging.getLogger(__name__)


# â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•
# HELPERS  
# â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

def _config_dataset():
    return Variable.get("Oceania_Incremental_Config", deserialize_json=True)["CONFIG_DATASET"]


def _sp_dataset():
    return Variable.get("SP_DATASET_ID")


def _get_credentials(conn_id):
    hook = GoogleBaseHook(gcp_conn_id=conn_id)
    return hook.get_credentials()


def run_bq_query(project_id, region, query, conn_id=None):
    credentials = _get_credentials(conn_id) if conn_id else None
    client      = bigquery.Client(project=project_id, location=region, credentials=credentials)
    job         = client.query(query)
    result      = job.result()
    return [dict(row) for row in result]


# â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•
# FETCH CONFIG
# â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

def fetch_config(project_id, region, bucket, source, ext_dataset, conn_id=None, **context):

    FETCH_CONFIG_SQL = f"""
    SELECT
        CONCAT('{project_id}.', bronze_bq_dataset_name, '.', bronze_bq_table_name) AS source_table,
        CONCAT('{project_id}.', silver_bq_dataset_name, '.', silver_bq_table_name) AS target_table,
        primary_key          AS primary_key,

        IFNULL(
            CAST(last_processed_read_timestamp AS STRING),
            '1900-01-01 00:00:00 UTC'
        )                    AS last_read_ts,

        source_database_name AS source_database,
        source_schema_name   AS schema_name,
        bronze_bq_table_name AS table_name,
        bronze_gcs_path      AS gcs_path,
        gcs_to_bq_watermark  AS gcs_watermark,
        IFNULL(gcs_to_bq_watermark_hour, 0) AS gcs_watermark_hour,

        bronze_bq_dataset_name,
        bronze_bq_table_name,
        silver_bq_dataset_name,
        silver_bq_table_name,

        -- NEW: del_ routing columns
        -- NULL â†’ coerced to 'FULL' â†’ no del_ call, silver only
        -- 'DEL+SILVER' â†’ DAG calls del SP first then silver SP
        IFNULL(execution_phase, 'FULL') AS execution_phase,
        del_execution_order             AS del_execution_order

    FROM `{project_id}.{_config_dataset()}.{CONFIG_TABLE}`
    WHERE is_active = TRUE
    AND LOWER(source_server_name) = LOWER('{source}')
    """

    rows = run_bq_query(project_id, region, FETCH_CONFIG_SQL, conn_id=conn_id)
    print(f"Fetched {len(rows)} active tables from config")
    for row in rows:
        print(row)

    return [
        {
            "table_config": row,
            "project_id":   project_id,
            "region":       region,
            "source":       source,
            "bucket":       bucket,
            "ext_dataset":  ext_dataset,
            "conn_id":      conn_id,
        }
        for row in rows
    ]


# â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•
# GCS URI BUILDER 
# â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

def get_existing_uris(bucket_name, gcs_path, from_date, from_hour, to_date, to_hour, conn_id=None):
    credentials    = _get_credentials(conn_id) if conn_id else None
    storage_client = storage.Client(credentials=credentials)
    path_prefix    = gcs_path.replace(f"gs://{bucket_name}/", "").rstrip("/")

    uris    = []
    from_dt = datetime(from_date.year, from_date.month, from_date.day, from_hour, tzinfo=timezone.utc)
    to_dt   = datetime(to_date.year,   to_date.month,   to_date.day,   to_hour,   tzinfo=timezone.utc)

    current = from_dt - timedelta(hours=3)
    bucket  = storage_client.bucket(bucket_name)
    print("start_date ---> ", from_dt)
    print("end_date ---> ",   to_dt)
    print("Current---->",     current)

    while current <= to_dt:
        prefix = (
            f"{path_prefix}/"
            f"{current.year}/{current.month:02d}/{current.day:02d}/{current.hour:02d}/"
        )
        blobs = list(bucket.list_blobs(prefix=prefix, max_results=1))
        if blobs:
            uri = f"gs://{bucket_name}/{prefix}*"
            uris.append(uri)
            print(f"Found data: {uri}")
        else:
            print(f"No data for {prefix} - skipping")

        current += timedelta(hours=1)

    return uris


# â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•
# WATERMARK-ONLY UPDATE  (OMITTED)
# â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

# def _update_watermark_only(project_id, region, table_name, conn_id=None):
#     sql = f"""
#         UPDATE `{project_id}.{_config_dataset()}.{CONFIG_TABLE}`
#         SET
#             gcs_to_bq_watermark      = DATE(TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 1 HOUR), 'UTC'),
#             gcs_to_bq_watermark_hour = EXTRACT(HOUR FROM TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 1 HOUR))
#         WHERE bronze_bq_table_name = '{table_name}'
#     """
#     try:
#         run_bq_query(project_id, region, sql, conn_id=conn_id)
#         print(f"[{table_name}] GCS watermark updated (no new data - moving forward)")
#     except Exception as e:
#         print(f"[{table_name}] WARNING: GCS watermark update failed: {e}")


# â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•
# CHECK & CREATE EXTERNAL TABLE  
# â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

def check_and_create_external_table(table_config, project_id, region, source, bucket, ext_dataset, conn_id=None, **context):

    last_read_ts   = table_config.get("last_read_ts")
    table_name     = table_config["table_name"]
    gcs_path       = table_config["gcs_path"]
    watermark      = date.fromisoformat(str(table_config["gcs_watermark"]))
    watermark_hour = int(table_config.get("gcs_watermark_hour") or 0)

    now     = datetime.now(timezone.utc) + timedelta(hours=1)
    to_date = now.date()
    to_hour = now.hour

    uris = get_existing_uris(bucket, gcs_path, watermark, watermark_hour, to_date, to_hour, conn_id=conn_id)

    if not uris:
        logger.info(f"[{table_name}] No GCS data found in date range - skipping.")
        # Skipped
        # _update_watermark_only(project_id, region, table_name, conn_id=conn_id)
        return {
            "table_config": None,
            "project_id":   project_id,
            "region":       region,
            "source":       source,
            "conn_id":      conn_id,
        }

    uris_literal = ", ".join(f"'{u}'" for u in uris)
    full_ref     = f"{project_id}.{ext_dataset}.{table_name}"

    ddl = f"""
        CREATE OR REPLACE EXTERNAL TABLE `{full_ref}`
        OPTIONS (
            format = 'AVRO',
            uris   = [{uris_literal}]
        )
    """

    try:
        credentials = _get_credentials(conn_id) if conn_id else None
        client      = bigquery.Client(project=project_id, location=region, credentials=credentials)
        client.query(ddl).result()
        logger.info(f"[{table_name}] External table created successfully.")
    except Exception as exc:
        logger.error(f"[{table_name}] External table creation failed: {exc}")
        logger.error(traceback.format_exc())
        raise

    check_data_sql = f"""
        SELECT MAX(TIMESTAMP_MILLIS(read_timestamp)) AS max_ts
        FROM `{full_ref}`
        WHERE TIMESTAMP_MILLIS(read_timestamp) > TIMESTAMP('{last_read_ts}')
    """

    result = run_bq_query(project_id, region, check_data_sql, conn_id=conn_id)
    max_ts = result[0].get("max_ts") if result else None

    print(f"[{table_name}] New data check (read_timestamp > {last_read_ts}): {result}")

    if not max_ts:
        print(f"[{table_name}] No new data found - skipping merge.")
        #Skipped
        # _update_watermark_only(project_id, region, table_name, conn_id=conn_id)
        return {
            "table_config": None,
            "project_id":   project_id,
            "region":       region,
            "source":       source,
            "conn_id":      conn_id,
        }

    table_config["max_batch_ts"] = str(max_ts)
    print(f"[{table_name}] New CDC data found. Locked batch upper bound at: {max_ts}")
    return {
        "table_config": table_config,
        "project_id":   project_id,
        "region":       region,
        "source":       source,
        "conn_id":      conn_id,
    }


# â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•
# METADATA WATERMARK UPDATE 
# â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

def _update_metadata_watermarks(project_id, region, source_table, table_name, max_batch_ts, conn_id=None):

    update_read_ts_sql = f"""
        UPDATE `{project_id}.{_config_dataset()}.{CONFIG_TABLE}`
        SET last_processed_read_timestamp = TIMESTAMP('{max_batch_ts}')
        WHERE bronze_bq_table_name = '{table_name}'
    """

    update_gcs_watermark_sql = f"""
        UPDATE `{project_id}.{_config_dataset()}.{CONFIG_TABLE}`
        SET
            gcs_to_bq_watermark      = DATE(TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 1 HOUR), 'UTC'),
            gcs_to_bq_watermark_hour = EXTRACT(HOUR FROM TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 1 HOUR))
        WHERE bronze_bq_table_name = '{table_name}'
    """

    try:
        run_bq_query(project_id, region, update_read_ts_sql, conn_id=conn_id)
        print(f"[{table_name}] last_processed_read_timestamp updated to {max_batch_ts}.")
        run_bq_query(project_id, region, update_gcs_watermark_sql, conn_id=conn_id)
        print(f"[{table_name}] gcs_to_bq_watermark updated.")
    except Exception as e:
        print(f"[{table_name}] WARNING: Metadata update failed: {e}")


# â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•
# RUN DEL  â€” NEW
# Calls sp_oceania_deletion (del-only SP).
# Skips silently when table_config is None or execution_phase != "DEL+SILVER".
# â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

def run_del(table_config, project_id, region, source, conn_id=None, **context):

    DEL_SP_NAME = f'sp_oceania_deletion_and_archival_silver_{source}'

    if table_config is None:
        print(f"[DELETION & ARCHIVAL BLOCK] [{table_name}] :: Skipping deletion inserts - No New Data")
        return {
            "table_config": None,
            "project_id":   project_id,
            "region":       region,
            "source":       source,
            "conn_id":      conn_id,
            "del_status":   "skipped",
            "del_inserted": 0,
        }

    table_name      = table_config["table_name"]
    execution_phase = table_config.get("execution_phase", "FULL")

    if execution_phase != "DEL+SILVER":
        print(f"[DELETION & ARCHIVAL BLOCK] [{table_name}] execution_phase='{execution_phase}' - No deletion SP call needed.")
        return {
            "table_config": table_config,
            "project_id":   project_id,
            "region":       region,
            "source":       source,
            "conn_id":      conn_id,
            "del_status":   "skipped",
            "del_inserted": 0,
        }

    source_table = table_config["source_table"]
    target_table = table_config["target_table"]
    max_batch_ts = table_config["max_batch_ts"]

    print(f"[DELETION & ARCHIVAL BLOCK] {table_name} -> {DEL_SP_NAME}")

    query = f"""
    CALL `{project_id}.{_sp_dataset()}.{DEL_SP_NAME}`(
        '{source_table}',
        '{target_table}',
        TIMESTAMP('{max_batch_ts}')
    );
    """

    credentials = _get_credentials(conn_id) if conn_id else None
    client      = bigquery.Client(project=project_id, location=region, credentials=credentials)

    del_inserted = 0
    del_status   = None

    try:
        job        = client.query(query)
        result_set = job.result()

        for row in result_set:
            del_inserted = row.del_inserted if hasattr(row, "del_inserted") else 0
            print(f"[{table_name}] del_inserted: {del_inserted}")
            break

        del_status = "SUCCESS"
        print(f"[{table_name}] Del SP completed. del_ rows written: {del_inserted}")

    except Exception as e:
        del_status = "FAILED"
        print(f"[ERROR] Del SP failed for {table_name}: {e}")
        raise

    return {
        "table_config": table_config,
        "project_id":   project_id,
        "region":       region,
        "source":       source,
        "conn_id":      conn_id,
        "del_status":   del_status,
        "del_inserted": del_inserted,
    }


# â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•
# RUN MERGE 
# Calls sp_oceania_deletion_{source}.
#
# How it works:
#   run_del_group pushes del_inserted to XCom keyed by:
#     task_id = del_order_{del_execution_order}.run_del
#     key     = del_inserted_{table_name}
#   run_merge pulls that value here and uses it as deleted_rows.
#   If XCom pull returns None (del group didn't run or table not found)
#   falls back to silver dml_statistics deleted count.
# â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

def run_merge(table_config, project_id, source, region, conn_id=None, **context):

    SP_NAME = f"sp_oceania_merge_bronze_to_silver_{source}"

    dag_run        = context.get("dag_run")
    dag_id         = dag_run.dag_id     if dag_run else None
    dag_start_time = dag_run.start_date if dag_run else None

    if table_config is None:
        print("Skipping - no new data")
        return {
            "table_config":   None,
            "project_id":     project_id,
            "region":         region,
            "dag_id":         dag_id,
            "dag_start_time": dag_start_time,
            "dag_end_time":   datetime.now(timezone.utc),
            "dag_status":     "skipped",
            "job_id":         None,
            "bq_status":      None,
            "record_count":   0,
            "inserted":       0,
            "updated":        0,
            "deleted":        0,
            "error_message":  None,
            "conn_id":        conn_id,
        }

    source_table = table_config["source_table"]
    target_table = table_config["target_table"]
    table_name   = table_config["table_name"]
    max_batch_ts = table_config["max_batch_ts"]
    execution_phase = table_config.get("execution_phase", "FULL")
    del_order       = table_config.get("del_execution_order")

    print(f"[MERGE] {source_table} -> {target_table}")

    query = f"""
    CALL `{project_id}.{_sp_dataset()}.{SP_NAME}`(
        '{source_table}',
        '{target_table}',
        TIMESTAMP('{max_batch_ts}')
    );
    """

    credentials = _get_credentials(conn_id) if conn_id else None
    client      = bigquery.Client(project=project_id, location=region, credentials=credentials)

    job_id        = None
    affected_rows = 0
    inserted_rows = 0
    updated_rows  = 0
    silver_purged_rows = 0  # Physical rows purged from Silver
    audit_deleted_rows = 0  # Final count chosen for audit
    del_captured_rows = 0  # Rows written by Del SP
    bq_status     = None
    error_message = None

    try:
        job        = client.query(query)
        job_id     = job.job_id
        result_set = job.result()

        for row in result_set:
            affected_rows = row.affected_rows
            inserted_rows = row.inserted
            updated_rows  = row.updated
            silver_purged_rows = row.deleted
            print(f"Inserted : {row.inserted} | Updated : {row.updated} | Deleted : {row.deleted}")
            break

        bq_status = "SUCCESS"
        print(f"[{table_name}] Merged successfully. Rows affected: {affected_rows}")
        
        # â”€â”€ CHANGE: use del_inserted from XCom as deleted count â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
        # For tables with del_ config (DEL+SILVER):
        #   deleted = rows written to del_ table by del SP
        #   this is what was actually "captured as deleted" in this batch
        # For all other tables (FULL):
        #   deleted = silver MERGE dml_statistics deleted count 
        if execution_phase == "DEL+SILVER" and del_order is not None:
            ti = context.get("ti")
            if ti:
                xcom_del_inserted = ti.xcom_pull(
                    task_ids=f"del_order_{del_order}.run_del",
                    key=f"del_inserted_{table_name}"
                )
                if xcom_del_inserted is not None:
                    del_captured_rows = int(xcom_del_inserted)
            if (silver_purged_rows == 0 and del_captured_rows > 0) or (silver_purged_rows <= del_captured_rows ):
                audit_deleted_rows = del_captured_rows
                print(f"[{table_name}] [Audit Rule] Silver deleted 0 rows, but Del SP captured {del_captured_rows} rows. Using del_inserted={del_captured_rows} for audit.")
            else:
                audit_deleted_rows = silver_purged_rows
                print(
                    f"[{table_name}] [Audit Rule] Using Silver purged count={silver_purged_rows} for audit.")

        # â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
        print(
            f"""\n
            ======================================================================
            TABLE AUDIT SUMMARY: {table_name}
            ======================================================================
                â€¢ Silver Rows Inserted      : {inserted_rows}
                â€¢ Silver Rows Updated       : {updated_rows}
                â€¢ Silver Rows Purged (Live) : {silver_purged_rows} (existed in Silver prior to run)
                â€¢ Del SP Captured (del_)    : {del_captured_rows} (total CDC deletes captured)
                â€¢ FINAL AUDIT DELETED COUNT : {audit_deleted_rows}
                â€¢ Total Rows Affected       : {affected_rows}
            ======================================================================        
        """.strip()
        )

        _update_metadata_watermarks(project_id, region, source_table, table_name, max_batch_ts, conn_id=conn_id)

    except Exception as e:
        bq_status     = "FAILED"
        error_message = str(e)
        print(f"[ERROR] Merge failed for {source_table}: {error_message}")
        raise

    return {
        "table_config":   table_config,
        "project_id":     project_id,
        "region":         region,
        "dag_id":         dag_id,
        "dag_start_time": dag_start_time,
        "dag_end_time":   datetime.utcnow(),
        "dag_status":     "success" if bq_status == "SUCCESS" else "failed",
        "job_id":         job_id,
        "bq_status":      bq_status,
        "record_count":   affected_rows,
        "inserted":       inserted_rows,
        "updated":        updated_rows,
        "deleted":        audit_deleted_rows,   # del_inserted for del_ tables, dml deleted for others
        "error_message":  error_message,
        "conn_id":        conn_id,
    }


# â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•
# AUDIT 
# â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

def update_silver_audit(table_config, project_id, region, dag_id, dag_start_time, dag_end_time,
                        dag_status, job_id, bq_status, record_count, error_message,
                        inserted, updated, deleted, conn_id=None, **context):

    if table_config is None:
        print("Skipping audit - no data processed")
        return None

    run_id = context.get("dag_run").run_id if context.get("dag_run") else None

    def sql_str(v):
        if v is None:
            return "NULL"
        cleaned = str(v).replace("'", "''").replace("\n", " ").replace("\r", " ")
        return f"'{cleaned}'"

    def sql_int(v):
        return "NULL" if v is None else int(v)

    def strip_tz(v):
        if v is None:
            return None
        if hasattr(v, "tzinfo") and v.tzinfo is not None:
            return v.replace(tzinfo=None)
        return v

    query = f"""
    CALL `{project_id}.{_sp_dataset()}.{AUDIT_SP}`(
        {sql_str(run_id)},
        {sql_str(dag_id)},
        {sql_str(table_config.get('source_database'))},
        {sql_str(table_config.get('schema_name'))},
        {sql_str(table_config.get('table_name'))},
        {sql_str(table_config.get('bronze_bq_dataset_name'))},
        {sql_str(table_config.get('bronze_bq_table_name'))},
        {sql_str(table_config.get('silver_bq_dataset_name'))},
        {sql_str(table_config.get('silver_bq_table_name'))},
        {sql_str(table_config.get('last_read_ts'))},
        {sql_str(table_config.get('gcs_watermark'))},
        {sql_str(job_id)},
        {sql_str(bq_status)},
        {sql_int(record_count)},
        {sql_str(error_message)},
        {sql_str(dag_status)},
        {sql_str(strip_tz(dag_start_time))},
        {sql_str(strip_tz(dag_end_time))},
        'UPSERT',
        {sql_int(inserted)},
        {sql_int(updated)},
        {sql_int(deleted)}
    )
    """
    run_bq_query(project_id, region, query, conn_id=conn_id)