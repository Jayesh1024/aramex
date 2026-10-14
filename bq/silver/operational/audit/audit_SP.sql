CREATE OR REPLACE PROCEDURE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_store_procedure.sp_update_oceania_audit_log`(run_id STRING, dag_id STRING, source_database_name STRING, source_schema_name STRING, source_table_name STRING, bronze_bq_dataset_name STRING, bronze_bq_table_name STRING, silver_bq_dataset_name STRING, silver_bq_table_name STRING, last_lsn STRING, gcs_to_bq_watermark STRING, bq_job_id STRING, bq_status STRING, bq_record_count INT64, error_message STRING, dag_status STRING, dag_start_time STRING, dag_end_time STRING, operation STRING, rows_inserted INT64, rows_updated INT64, rows_deleted INT64)
BEGIN

INSERT INTO `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_audit_tables.bq_tb_oceania_incremental_audit`
(
    run_id,
    dag_id,
    source_database_name,
    source_schema_name,
    source_table_name,
    bronze_bq_dataset_name,
    bronze_bq_table_name,
    silver_bq_dataset_name,
    silver_bq_table_name,
    last_lsn,
    gcs_to_bq_watermark,
    bq_job_id,
    bq_status,
    bq_record_count,
    error_message,
    dag_status,
    dag_end_time,
    load_type,
    inserted_at,
    rows_inserted,
    rows_updated,
    rows_deleted
)
VALUES
(
    run_id,
    dag_id,
    source_database_name,
    source_schema_name,
    source_table_name,
    bronze_bq_dataset_name,
    bronze_bq_table_name,
    silver_bq_dataset_name,
    silver_bq_table_name,
    last_lsn,
    CAST(gcs_to_bq_watermark AS DATE),
    bq_job_id,
    bq_status,
    bq_record_count,
    error_message,
    dag_status,
    CAST(dag_end_time AS DATETIME),
    'Merge',
    CURRENT_DATETIME(),
    rows_inserted,
    rows_updated,
    rows_deleted
);

END;