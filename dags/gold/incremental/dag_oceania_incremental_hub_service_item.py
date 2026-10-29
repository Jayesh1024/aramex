"""
Completed DAG for SSIS package: HUB_ServiceItem
Migration: SSIS -> BigQuery
Formatting: Jinja2 Templating for Parameters
"""
from __future__ import annotations

from datetime import datetime

from airflow import DAG
from airflow.models import Variable
from airflow.providers.google.cloud.operators.bigquery import BigQueryInsertJobOperator
from airflow.utils.task_group import TaskGroup
from Oceania.utils.callbacks import on_task_failure

GCP_PROJECT_ID = Variable.get("PROJECT_ID")
SP_DATASET_ID = Variable.get("SP_DATASET_ID")
TARGET_DATASET_ID = Variable.get("TARGET_DATASET_ID")
GCP_CONN_ID = Variable.get("GCP_CONN_ID")


# --- Project Configuration ---

default_args = {
    'owner': 'airflow',
    'retries': 3,
    'on_failure_callback': on_task_failure,
}

with DAG(
    dag_id="ssis_skeleton_hub_serviceitem",
    start_date=datetime(2024, 1, 1),
    schedule=None,
    catchup=False,
    default_args=default_args,
    max_active_runs=1,
    tags=["ssis", "skeleton", "hub_serviceitem", "RecordSource_Fastway", "Incremental"],
    params={
        "DisableFinal": 0,
        "DisableStaging": 0,
        "process_id": 659,
        "RecordSource": 'Fastway',
    },
) as dag:

    # --- Package\Staging ---
    with TaskGroup(group_id="tg_package_staging") as tg_staging:
        # STOCK:SEQUENCE — ref_id: Package\Staging

        # ref_id: Package\Staging\Truncate fl_ServiceItem_Stg
        op_4 = BigQueryInsertJobOperator(
            task_id="package_staging_truncate_fl_serviceitem_stg",
            gcp_conn_id=GCP_CONN_ID,
            location="europe-west2",
            configuration={
                "query": {
                    "query": f"TRUNCATE TABLE `{TARGET_DATASET_ID}.Staging_fl_ServiceItem_Stg`",
                    "useLegacySql": False,
                }
            },
            job_id="bq_gold_transformation_oceania",
        )

        # ref_id: Package\Staging\Load fl_ServiceItem_Stg (BQ: SP replaces SSIS pipeline)
        op_3 = BigQueryInsertJobOperator(
            task_id="package_staging_load_fl_serviceitem_stg",
            gcp_conn_id=GCP_CONN_ID,
            location="europe-west2",
            configuration={
                "query": {
                    "query": f"CALL `{SP_DATASET_ID}.sp_load_Staging_fl_ServiceItem_Stg`();",
                    "useLegacySql": False,
                }
            },
            job_id="bq_gold_transformation_oceania",
        )
        

    # --- Package\Final ---
    with TaskGroup(group_id="tg_package_final") as tg_final:
        # STOCK:SEQUENCE — ref_id: Package\Final

        # ref_id: Package\Final\Load HUB_ServiceItem — [dv].[Load_HUB_ServiceItem] ?,?
        op_1 = BigQueryInsertJobOperator(
            task_id="package_final_load_hub_serviceitem",
            gcp_conn_id=GCP_CONN_ID,
            location="europe-west2",
            configuration={
                "query": {
                    "query": f"CALL `{SP_DATASET_ID}.dv_Load_HUB_ServiceItem`({{{{ dag_run.conf.get('process_id', params.process_id) }}}}, '{{{{ params.RecordSource }}}}');",
                    "useLegacySql": False,
                }
            },
            job_id="bq_gold_transformation_oceania",
        )


    # --- Precedence ---
    op_4 >> op_3 >> op_1

    # TaskGroup-level precedence
    tg_staging >> tg_final