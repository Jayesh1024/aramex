from airflow import DAG
from airflow.models import Variable
from airflow.providers.google.cloud.operators.bigquery import BigQueryInsertJobOperator
import pendulum
from Oceania.utils.callbacks import on_task_failure

GCP_PROJECT_ID = Variable.get("PROJECT_ID")
SP_DATASET_ID = Variable.get("SP_DATASET_ID")
GCP_CONN_ID = Variable.get("GCP_CONN_ID")


default_args = {
    'owner': 'airflow',
    'retries': 3,
    'on_failure_callback': on_task_failure,
}

with DAG(
    dag_id="load_cf_productivity_nz",
    start_date=pendulum.datetime(2026, 4, 1, tz="Pacific/Auckland"),
    schedule_interval="30 6 * * *",
    catchup=False,
    default_args=default_args,
    max_active_runs=1,
    tags=["load", "cf", "productivity", "nz", "ssis", "Incremental"],
) as dag:

    op_1 = BigQueryInsertJobOperator(
        task_id="trigger_load_cf_productivity_nz",
        gcp_conn_id=GCP_CONN_ID,
        location="europe-west2",
        configuration={
            "query": {
                "query": f"CALL `{GCP_PROJECT_ID}.{SP_DATASET_ID}.Staging_Load_CF_Productivity_NZ`(-1717);",
                "use_legacy_sql": False,
            }
        },
        job_id="bq_gold_transformation_oceania",
    )
    
    op_1