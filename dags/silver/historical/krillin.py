from datetime import datetime, timedelta

from airflow import DAG
from airflow.models import Variable
from airflow.providers.google.cloud.operators.bigquery import BigQueryInsertJobOperator
from airflow.operators.python import PythonOperator
from airflow.providers.google.cloud.operators.dataflow import (
    DataflowStartFlexTemplateOperator,
)
from airflow.utils.trigger_rule import TriggerRule
from airflow.providers.google.cloud.transfers.gcs_to_bigquery import GCSToBigQueryOperator
from airflow.operators.empty import EmptyOperator
from Oceania.utils.utils_slv_hist import fetch_config, create_ext_tables, ctas_silver_from_ext,insert_audit_records, fail_dag
from Oceania.utils.callbacks import on_task_failure



PROJECT_ID = Variable.get("PROJECT_ID")
REGION = Variable.get("REGION")
CONF = Variable.get("Oceania_Historical_Config", deserialize_json=True)
USERNAME = CONF.get("USERNAME")
IMAGE_URI = CONF.get("IMAGE_URI")
PASSWORD_SECRET = CONF.get("PASSWORD_SECRET")
SERVICE_ACCOUNT = f"project-service-account@{PROJECT_ID}.iam.gserviceaccount.com"
CONFIG_TABLE = CONF.get("CONFIG_TABLE")
CONFIG_DATASET = CONF.get("CONFIG_DATASET")
AUDIT_DATASET = CONF.get("AUDIT_DATASET")
AUDIT_TABLE = CONF.get("AUDIT_TABLE")


# ----- CONFIG ----- 
BATCH_ID = 'Krillin1'
SOURCE = 'Krillin'



TEMPLATE_GCS_PATH = (
    CONF.get("TEMPLATE_GCS_PATH")
)

lower_SOURCE = SOURCE.lower()

default_args = {
    "start_date": datetime(2026, 3, 1),
    "on_failure_callback": on_task_failure,
}

dag = DAG(
    f'once_dag_{SOURCE}_oceania_historical_only_gcsToBq_{BATCH_ID}',
    default_args=default_args,
    description=f'Oceania Historical Load for Source = {SOURCE} and Batch = {BATCH_ID}',
    schedule_interval=None,
    catchup=False,
    tags=["dataflow", "historical", SOURCE]
)

# -------- TASKS ----------
start = EmptyOperator(
    task_id="start",
    dag=dag,
)

# ---- READ Config ---- 
get_config = PythonOperator(
    task_id="get_config",
    python_callable=fetch_config,
    op_kwargs={
        "project_id": PROJECT_ID,
        "batch_id": BATCH_ID,
        "config_table":CONFIG_TABLE,
        "config_dataset":CONFIG_DATASET
    },
    dag=dag,
)


create_ext = PythonOperator(
    task_id="create_ext_tables",
    python_callable=create_ext_tables,
    op_kwargs={
        "source": SOURCE,
        "project_id": PROJECT_ID
    },
    dag=dag,
)

ctas_silver = PythonOperator(
    task_id="ctas_silver_from_ext",
    python_callable=ctas_silver_from_ext,
    op_kwargs={
        "source": SOURCE,
        "project_id": PROJECT_ID,
    },
    dag=dag,
)

success_audit = PythonOperator(
    task_id="insert_success_audit",
    python_callable=insert_audit_records,
    op_kwargs={"status": "SUCCESS", "project_id": PROJECT_ID, "batch_id": BATCH_ID,"audit_dataset":AUDIT_DATASET, "audit_table":AUDIT_TABLE},
    dag=dag,
)

failed_audit = PythonOperator(
    task_id="insert_failed_audit",
    python_callable=insert_audit_records,
    op_kwargs={"status": "FAILED", "project_id": PROJECT_ID, "batch_id": BATCH_ID,"audit_dataset":AUDIT_DATASET, "audit_table":AUDIT_TABLE},
    trigger_rule=TriggerRule.ONE_FAILED,
    dag=dag,
)

mark_failed = PythonOperator(
    task_id="mark_failed",
    python_callable=fail_dag,
    trigger_rule=TriggerRule.ONE_SUCCESS,  # runs after failed_audit succeeds
    dag=dag,
)

end = EmptyOperator(task_id="end")


# --- DAG KA FLOW ---
start >> get_config >> create_ext >> ctas_silver >> success_audit >> end
[create_ext, ctas_silver] >> failed_audit >> mark_failed