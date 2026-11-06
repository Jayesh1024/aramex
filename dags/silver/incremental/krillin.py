from airflow import DAG
from airflow.operators.python import PythonOperator
from airflow.operators.empty import EmptyOperator
from airflow.utils.task_group import TaskGroup
from datetime import datetime, timedelta
from airflow.models import Variable

# drgfly-prod-euw2-composer-01/dags/Oceania_Deletions/audit_test

from Oceania.utils.utils_slv_inc import (
    fetch_config,
    run_merge,
    run_del,
    update_silver_audit,
    check_and_create_external_table
)
from Oceania.utils.callbacks import on_task_failure

default_args = {
    "owner": "data-eng",
    "start_date": datetime(2025, 1, 1),
    "retries": 2,
    "retry_delay": timedelta(minutes=2),
    "on_failure_callback": on_task_failure,
}

# ---- SOURCE -----
SOURCE          = "krillin"

# ----- DAG Vars -----
DAG_FREQ        = "hourly"
DAG_NAME        = f"{DAG_FREQ}_dag_oceania_{SOURCE}_incremental_upsert"
DAG_DESCRIPTION = f"Oceania E2E Incremental Pipeline for Source - {SOURCE}"
DAG_SCHEDULE    = "30 * * * *"

# ----- Airflow Vars ------
PROJECT_ID  = Variable.get("PROJECT_ID")
REGION      = Variable.get("REGION")
CONN_ID     = Variable.get("GCP_CONN_ID")
BUCKET      = Variable.get(f"{SOURCE.upper()}_SOURCE_BUCKET")
EXT_DATASET = Variable.get(f"{SOURCE.upper()}_BRONZE_DATASET_ID")
METADATA_TABLE = Variable.get("Oceania_Incremental_Config", deserialize_json=True)['METADATA_TABLE'] # "prj-drgfly-prod-sp-01.bq_ds_prod_euw2_config_tables.bq_tb_oceania_incremental_table_metadata"
DATASET_NAME   = Variable.get("Oceania_Incremental_Config", deserialize_json=True)['CONFIG_DATASET']


def get_max_del_order() -> int:
    """
    Queries the COPY metadata table at DAG parse time.
    Filters by source_server_name so KRILLIN DAG only counts KRILLIN tables
    and KRILLIN DAG only counts KRILLIN tables.
    Returns 0 when no del tables configured â€” DAG runs identically
    to current prod in that case.
    """
    try:
        from google.cloud import bigquery
        from airflow.providers.google.common.hooks.base_google import GoogleBaseHook
        hook        = GoogleBaseHook(gcp_conn_id=CONN_ID)
        credentials = hook.get_credentials()
        client      = bigquery.Client(project=PROJECT_ID, credentials=credentials)
        result      = client.query(f"""
            SELECT IFNULL(MAX(del_execution_order), 0) AS max_order
            FROM `{PROJECT_ID}.{DATASET_NAME}.{METADATA_TABLE}`
            WHERE LOWER(execution_phase)    = 'del+silver'
            AND   del_execution_order       IS NOT NULL
            AND   LOWER(source_server_name) = LOWER('{SOURCE}')
        """).result()
        return list(result)[0].max_order
    except Exception as e:
        # Column does not exist yet or any other query error.
        # Return 0 so DAG parses cleanly Ã¢â‚¬â€ no del task groups created.
        # Once ALTER TABLE runs and metadata is populated, next DAG
        # parse cycle will pick up the correct value automatically.
        print(f"[get_max_del_order] Could not query del order: {e}. Defaulting to 0.")
        return 0


MAX_DEL_ORDER = get_max_del_order()


def run_del_group(order: int, **context):
    """
    Runs sp_oceania_del_load for all tables at del_execution_order=order.
    Reads XCom from check_and_create_external_table.
    Skips tables not configured for DEL+SILVER.

    CHANGE: After each table's del SP completes, pushes del_inserted
    count to XCom keyed by table_name. run_merge reads this value
    and uses it as the deleted count in the audit log for del_ tables.
    """
    from concurrent.futures import ThreadPoolExecutor, as_completed

    ti          = context["ti"]
    all_outputs = ti.xcom_pull(task_ids="check_and_create_external_table")

    group_outputs = [
        out for out in (all_outputs or [])
        if out is not None
        and out.get("table_config") is not None
        and out["table_config"].get("execution_phase") == "DEL+SILVER"
        and out["table_config"].get("del_execution_order") == order
    ]

    if not group_outputs:
        print(f"DEL order={order}: no tables configured, skipping.")
        return []

    print(f"DEL order={order}: {[o['table_config']['table_name'] for o in group_outputs]}")

    results = []
    with ThreadPoolExecutor(max_workers=4) as executor:
        futures = {
            executor.submit(
                run_del,
                table_config=out["table_config"],
                project_id=out["project_id"],
                region=out["region"],
                source=out["source"],
                conn_id=out["conn_id"],
            ): out
            for out in group_outputs
        }
        for future in as_completed(futures):
            out = futures[future]
            try:
                result = future.result()
                results.append(result)

                table_name   = out["table_config"]["table_name"]
                del_inserted = result.get("del_inserted", 0) or 0

                # Push del_inserted to XCom keyed by table_name
                # run_merge reads this to use as deleted count in audit
                # for tables with del_ config instead of silver dml deleted count
                ti.xcom_push(
                    key=f"del_inserted_{table_name}",
                    value=del_inserted
                )
                print(f"  DEL done: {table_name} | del_inserted={del_inserted}")

            except Exception as e:
                raise RuntimeError(
                    f"DEL order={order} failed for "
                    f"{out['table_config']['table_name']}: {e}"
                )

    return results


with DAG(
    DAG_NAME,
    default_args=default_args,
    description=DAG_DESCRIPTION,
    schedule_interval=DAG_SCHEDULE,
    catchup=False,
    max_active_runs=1,
    max_active_tasks=4
) as dag:

    start = EmptyOperator(task_id="start")

    fetch_config_task = PythonOperator(
        task_id="fetch_config",
        python_callable=fetch_config,
        op_kwargs={
            "project_id":  PROJECT_ID,
            "region":      REGION,
            "bucket":      BUCKET,
            "ext_dataset": EXT_DATASET,
            "source":      SOURCE,
            "conn_id":     CONN_ID
        },
    )

    check_and_create_ext_task = PythonOperator.partial(
        task_id="check_and_create_external_table",
        python_callable=check_and_create_external_table,
        map_index_template="{{ task.op_kwargs['table_config']['table_name'] if task.op_kwargs['table_config'] is not none else 'skipped' }}",
    ).expand(op_kwargs=fetch_config_task.output)

    # DEL task groups Ã¢â‚¬â€ built from actual metadata at parse time
    del_tasks = []
    for order in range(1, MAX_DEL_ORDER + 1):
        with TaskGroup(group_id=f"del_order_{order}") as tg:
            PythonOperator(
                task_id="run_del",
                python_callable=run_del_group,
                op_kwargs={"order": order},
                trigger_rule="all_success",
            )
        del_tasks.append(tg)

    for i in range(len(del_tasks) - 1):
        del_tasks[i] >> del_tasks[i + 1]

    # merge_silver Ã¢â‚¬â€ unchanged, expands from check_and_create output
    # calls sp_oceania_deletion_{source} exactly as before
    merge_silver = PythonOperator.partial(
        task_id="merge_silver",
        python_callable=run_merge,
        trigger_rule="all_success",
        map_index_template="{{ task.op_kwargs['table_config']['table_name'] if task.op_kwargs['table_config'] is not none else 'skipped' }}",
    ).expand(
        op_kwargs=check_and_create_ext_task.output
    )

    audit_silver = PythonOperator.partial(
        task_id="audit_silver",
        python_callable=update_silver_audit,
        trigger_rule="all_done",
        map_index_template="{{ task.op_kwargs['table_config']['table_name'] if task.op_kwargs['table_config'] is not none else 'skipped' }}",
    ).expand(
        op_kwargs=merge_silver.output
    )

    end = EmptyOperator(task_id="end")

    if MAX_DEL_ORDER == 0:
        # No del tables Ã¢â‚¬â€ identical to your current prod DAG flow
        start >> fetch_config_task >> check_and_create_ext_task >> merge_silver >> audit_silver >> end
    else:
        start >> fetch_config_task >> check_and_create_ext_task >> del_tasks[0]
        del_tasks[-1] >> merge_silver >> audit_silver >> end