from airflow import DAG
from airflow.models import Variable
from airflow.providers.google.cloud.operators.bigquery import BigQueryInsertJobOperator
import pendulum
from Oceania.utils.callbacks import on_task_failure

GCP_PROJECT_ID = Variable.get("PROJECT_ID")
SP_DATASET_ID = Variable.get("SP_DATASET_ID")
GCP_CONN_ID = Variable.get("GCP_CONN_ID")

default_args = {
    "on_failure_callback": on_task_failure,
}

with DAG(
    default_args=default_args,
    dag_id="load_cf_productivity_nz_Hist",
    start_date=pendulum.datetime(2026, 4, 1, tz="Pacific/Auckland"),
    schedule=None,
    catchup=False,
    tags=["load", "cf", "productivity", "nz", "Historical"],
) as dag:

    op_1 = BigQueryInsertJobOperator(
        task_id="trigger_load_cf_productivity_nz",
        gcp_conn_id=GCP_CONN_ID,
        location="europe-west2",
        configuration={
            "query": {
                "query": f"CALL `{GCP_PROJECT_ID}.{SP_DATASET_ID}.Staging_Load_CF_Productivity_NZ_Hist`(-1717);",
                "use_legacy_sql": False,
            }
        },
        job_id="bq_gold_transformation_oceania",
    )
    
    op_1