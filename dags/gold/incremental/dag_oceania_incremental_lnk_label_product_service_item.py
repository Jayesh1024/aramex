"""
Completed DAG for SSIS package: LNK_Label_Product_ServiceItem
Migration: SSIS -> BigQuery

Table names use schema_tablename (e.g. Staging_Label_Product_ServiceItem_Stg). Procedures use schema_proc (e.g.
dv_Load_LNK_Label_Product_ServiceItem).

RecordSource (metadata param_1.variable_name) maps to params.RecordSource (add
_2, … if metadata lists more distinct RecordSource variable_name values).

Precedence: Staging truncate → Staging load (dv SP) → Final LNK → Final LSAT (executable_dependencies: LNK
downstream is LSAT, not parallel).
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
    dag_id="ssis_skeleton_lnk_label_product_serviceitem",
    start_date=datetime(2024, 1, 1),
    schedule=None,
    catchup=False,
    default_args=default_args,
    max_active_runs=1,
    tags=["ssis", "skeleton", "lnk_label_product_serviceitem", "RecordSource_MyFastway", "Incremental"],
    params={
        "DisableFinal": 0,
        "DisableStaging": 0,
        "process_id": 718,
        "RecordSource": 'MyFastway',
    },
) as dag:

    # --- Package\Staging ---
    with TaskGroup(group_id="tg_package_staging") as tg_staging:
        # STOCK:SEQUENCE — ref_id: Package\Staging

        # ref_id: Package\Staging\Truncate Label_Product_ServiceItem_Stg — TRUNCATE [Staging].[Label_Product_ServiceItem_Stg]
        op_4 = BigQueryInsertJobOperator(
            task_id="package_staging_truncate_label_product_serviceitem_stg",
            gcp_conn_id=GCP_CONN_ID,
            location="europe-west2",
            configuration={
                "query": {
                    "query": f"TRUNCATE TABLE `{TARGET_DATASET_ID}.Staging_Label_Product_ServiceItem_Stg`",
                    "useLegacySql": False,
                }
            },
            job_id="bq_gold_transformation_oceania",
        )

        # ref_id: Package\Staging\Load Label_Product_ServiceItem_Stg — Exec [dv].[Load_Label_Product_ServiceItem_Stg] ?,?
        op_3 = BigQueryInsertJobOperator(
            task_id="package_staging_load_label_product_serviceitem_stg",
            gcp_conn_id=GCP_CONN_ID,
            location="europe-west2",
            configuration={
                "query": {
                    "query": (
                        f"CALL `{SP_DATASET_ID}.dv_Load_Label_Product_ServiceItem_Stg`({{{{ dag_run.conf.get('process_id', params.process_id) }}}}, '{{{{ params.RecordSource }}}}');"
                    ),
                    "useLegacySql": False,
                }
            },
            job_id="bq_gold_transformation_oceania",
        )


    # --- Package\Final ---
    with TaskGroup(group_id="tg_package_final") as tg_final:
        # STOCK:SEQUENCE — ref_id: Package\Final

        # ref_id: Package\Final\Load LNK_Label_Product_ServiceItem — Exec [dv].[Load_LNK_Label_Product_ServiceItem] ?,?
        op_2 = BigQueryInsertJobOperator(
            task_id="package_final_load_lnk_label_product_serviceitem",
            gcp_conn_id=GCP_CONN_ID,
            location="europe-west2",
            configuration={
                "query": {
                    "query": (
                        f"CALL `{SP_DATASET_ID}.dv_Load_LNK_Label_Product_ServiceItem`({{{{ dag_run.conf.get('process_id', params.process_id) }}}}, '{{{{ params.RecordSource }}}}');"
                    ),
                    "useLegacySql": False,
                }
            },
            job_id="bq_gold_transformation_oceania",
        )

        # ref_id: Package\Final\Load LSAT_Label_Product_ServiceItem — Exec [dv].[Load_LSAT_Label_Product_ServiceItem] ?,?
        op_1 = BigQueryInsertJobOperator(
            task_id="package_final_load_lsat_label_product_serviceitem",
            gcp_conn_id=GCP_CONN_ID,
            location="europe-west2",
            configuration={
                "query": {
                    "query": (
                        f"CALL `{SP_DATASET_ID}.dv_Load_LSAT_Label_Product_ServiceItem`({{{{ dag_run.conf.get('process_id', params.process_id) }}}}, '{{{{ params.RecordSource }}}}');"
                    ),
                    "useLegacySql": False,
                }
            },
            job_id="bq_gold_transformation_oceania",
        )


    op_4 >> op_3 >> op_2 >> op_1

    # TaskGroup-level precedence
    tg_staging >> tg_final
