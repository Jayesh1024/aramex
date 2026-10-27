from airflow import DAG
from airflow.operators.trigger_dagrun import TriggerDagRunOperator
import pendulum
from Oceania.utils.callbacks import on_task_failure

default_args = {
    "on_failure_callback": on_task_failure,
}

with DAG(
    default_args=default_args,
    dag_id="ssis_skeleton_interim_scans_Hist",
    start_date=pendulum.datetime(2026, 4, 1, tz="Pacific/Auckland"),
    schedule_interval=None,
    catchup=False,
    tags=["interim", "scans", "ssis", "Historical"],
) as dag:

    op_1 = TriggerDagRunOperator(
        task_id="trigger_interim_lnk_scan",
        trigger_dag_id="ssis_skeleton_interim_lnk_scan_Hist",
        wait_for_completion=True,
        poke_interval=30,
        reset_dag_run=True
    )

    op_2 = TriggerDagRunOperator(
        task_id="trigger_interim_fact_scan_kpi",
        trigger_dag_id="ssis_skeleton_interim_fact_scan_kpi_Hist",
        wait_for_completion=True,
        poke_interval=30,
        reset_dag_run=True
    )


    op_1 >> op_2