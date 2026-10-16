from airflow.models import Variable
from google.cloud import bigquery, storage
from datetime import datetime, timedelta


# --- FUNCTIONS ---
def fetch_config(project_id, batch_id,config_table,config_dataset,**context):

    bq = bigquery.Client(project=project_id)

    query = f"""
        SELECT table_name, schema_name, target_path,database_name
        FROM `{config_dataset}.{config_table}`
        WHERE batch_id = '{batch_id}'
        AND is_active = TRUE
    """

    rows = list(bq.query(query))

    config = [
        {
            "table_name": r.table_name,
            "schema_name": r.schema_name,
            "database_name": r.database_name,
            "target_path": r.target_path,
        }
        for r in rows
    ]

    print("Config rows:", config)

    return config

def create_ext_tables(source, project_id, **context):

    source = source.lower()
    config_rows = context["ti"].xcom_pull(task_ids="get_config")
    bq = bigquery.Client(project=project_id, location="europe-west2")

    for row in config_rows:
        table_name = f"{row['database_name']}_{row['schema_name']}_{row['table_name']}"
        silver_dataset = Variable.get(f"{source.upper()}_SILVER_DATASET_ID")
        ext_table_ref = f"{project_id}.{silver_dataset}.{table_name}_EXT"
        gcs_uri = f"{row['target_path']}*.parquet"

        ext_config = bigquery.ExternalConfig("PARQUET")
        ext_config.source_uris = [gcs_uri]
        ext_config.autodetect = True

        table = bigquery.Table(ext_table_ref)
        table.external_data_configuration = ext_config

        bq.delete_table(ext_table_ref, not_found_ok=True)
        bq.create_table(table)

        print(f"âœ… EXT created: {ext_table_ref} â†’ {gcs_uri}")

def ctas_silver_from_ext(source, project_id, **context):

    BQ_TYPE_NORMALIZER = {
        "FLOAT": "FLOAT64",
        "INTEGER": "INT64",
        "BOOLEAN": "BOOL",
    }

    source = source.lower()
    config_rows = context["ti"].xcom_pull(task_ids="get_config")
    bq = bigquery.Client(project=project_id, location="europe-west2")

    silver_dataset = Variable.get(f"{source.upper()}_SILVER_DATASET_ID")

    for row in config_rows:
        table_name      = f"{row['database_name']}_{row['schema_name']}_{row['table_name']}"
        ext_table_id    = f"{project_id}.{silver_dataset}.{table_name}_EXT"
        silver_table_id = f"{project_id}.{silver_dataset}.{table_name}"

        # --- 1. Fetch EXT schema ---
        ext_table  = bq.get_table(ext_table_id)
        ext_schema = {field.name: field.field_type for field in ext_table.schema}

        # --- 2. Fetch Silver schema ---
        silver_table  = bq.get_table(silver_table_id)
        silver_fields = silver_table.schema
        silver_schema = {f.name: f for f in silver_fields}

        # --- 3. Build SELECT with CASTs ---
        select_cols = []
        for field in silver_fields:
            col_name    = field.name
            silver_type = field.field_type
            ext_type    = ext_schema.get(col_name)
            sql_type    = BQ_TYPE_NORMALIZER.get(silver_type, silver_type)

            if ext_type is None:
                print(f"  [{col_name}] not in EXT â†’ selecting NULL")
                select_cols.append(f"  CAST(NULL AS {sql_type}) AS `{col_name}`")

            elif col_name == "ingestion_time":
                if ext_type == "TIMESTAMP":
                    select_cols.append(f"  `{col_name}`")
                else:
                    select_cols.append(f"  CAST(`{col_name}` AS TIMESTAMP) AS `{col_name}`")

            elif ext_type == silver_type:
                select_cols.append(f"  `{col_name}`")

            else:
                print(f"  [{col_name}] EXT={ext_type} â†’ Silver={silver_type}, adding CAST")
                select_cols.append(f"  CAST(`{col_name}` AS {sql_type}) AS `{col_name}`")

        select_clause = ",\n".join(select_cols)

        # --- 4. INSERT directly into existing Silver table ---
        insert_sql = f"""
            INSERT INTO `{silver_table_id}`
            SELECT
            {select_clause}
            FROM `{ext_table_id}`;
            """
        print(f"[{table_name}] Running INSERT:\n{insert_sql}")

        job = bq.query(insert_sql)
        job.result()
        print(f"[{table_name}] INSERT complete â€” job: {job.job_id}, rows: {job.num_dml_affected_rows}")

        # --- 5. Drop EXT table (cleanup) ---
        bq.delete_table(ext_table_id, not_found_ok=True)
        print(f"[{table_name}] EXT table dropped: {ext_table_id}")
 
def _get_gcs_metrics(target_path: str) -> dict:
    import pyarrow.parquet as pq
    import pyarrow.fs as pafs
 
    client = storage.Client()
 
    path = target_path.replace("gs://", "")
    bucket_name, prefix = path.split("/", 1)
 
    blobs = list(client.list_blobs(bucket_name, prefix=prefix, delimiter=None))
    parquet_blobs = [b for b in blobs if b.name.endswith(".parquet")]
 
    if not parquet_blobs:
        print(f"No parquet files found at {target_path}")
        return {"file_size_mb": 0.0, "record_count": 0}
 
    total_bytes = 0
    total_rows = 0
 
    gcs_fs = pafs.GcsFileSystem()
 
    for blob in parquet_blobs:
        total_bytes += blob.size
 
        gcs_path = f"{bucket_name}/{blob.name}"
        try:
            pf = pq.ParquetFile(gcs_fs.open_input_file(gcs_path))
            total_rows += pf.metadata.num_rows
        except Exception as e:
            print(f"Could not read parquet metadata for {blob.name}: {e}")
 
    return {
        "file_size_mb": round(total_bytes / (1024 * 1024), 4),
        "record_count": total_rows,
    }

def fail_dag(**context):
    raise Exception("DAG marked as FAILED due to upstream failure")

def insert_audit_records(status, batch_id, project_id,audit_dataset,audit_table,error_message=None, **context):
    bq = bigquery.Client(project=project_id, location="europe-west2")
    dag_id = context["dag"].dag_id
    run_id = context["run_id"]
 
    job_info = context["ti"].xcom_pull(task_ids=f"run_historical_{batch_id}")
 
    dataflow_job_id = job_info.get("id") if job_info else None
    dataflow_job_name = job_info.get("name") if job_info else None
 
    runtime_mins = None
    if job_info:
        try:
            create_time = datetime.fromisoformat(job_info["createTime"].replace("Z", "+00:00"))
            end_time = datetime.fromisoformat(job_info["currentStateTime"].replace("Z", "+00:00"))
            runtime_mins = round((end_time - create_time).total_seconds() / 60, 4)
        except (KeyError, ValueError) as e:
            print(f"Could not compute runtime: {e}")
 
    config_rows = context["ti"].xcom_pull(task_ids="get_config")
    error_message = None
    audit_rows = []
 
    for row in config_rows:
        if status == "SUCCESS":
            gcs_metrics = _get_gcs_metrics(row["target_path"])
        else:
            gcs_metrics = {"file_size_mb": None, "record_count": None}
 
        audit_rows.append({
            "object_name": f"{row['table_name']}_{run_id}",
            "dag_id": dag_id,
            "run_id": run_id,
            "dataflow_job_id": dataflow_job_id,
            "status": status,
            "batch_id": batch_id,
            "table_name": row["table_name"],
            "database_name": row["database_name"],
            "schema_name": row["schema_name"],
            "target_path": row["target_path"],
            "total_record_count": gcs_metrics["record_count"],
            "total_size_mb": gcs_metrics["file_size_mb"],
            "runtime_mins": runtime_mins,
            "last_run_datetime": datetime.utcnow().strftime("%Y-%m-%d %H:%M:%S"),
            "error_message": error_message,
        })
 
    errors = bq.insert_rows_json(f"{audit_dataset}.{audit_table}", audit_rows)
    print("Insert errors:", errors)
    if errors:
        raise Exception(errors)