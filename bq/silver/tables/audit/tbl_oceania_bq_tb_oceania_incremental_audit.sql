DROP TABLE IF EXISTS `${PROJECT_ID}.${AUDIT_DATASET_ID}.bq_tb_oceania_incremental_audit`;
CREATE TABLE `${PROJECT_ID}.${AUDIT_DATASET_ID}.bq_tb_oceania_incremental_audit`
(
  run_id STRING OPTIONS(description="Unique ID for the specific pipeline run (e.g., Airflow Run ID)"),
  dag_id STRING OPTIONS(description="Name of the Airflow DAG"),
  source_database_name STRING OPTIONS(description="Source database name"),
  source_schema_name STRING OPTIONS(description="Source schema name"),
  source_table_name STRING OPTIONS(description="Source table name"),
  bronze_bq_dataset_name STRING OPTIONS(description="Target Bronze dataset"),
  bronze_bq_table_name STRING OPTIONS(description="Target Bronze table"),
  silver_bq_dataset_name STRING OPTIONS(description="Target Silver dataset"),
  silver_bq_table_name STRING OPTIONS(description="Target Silver table"),
  last_lsn STRING OPTIONS(description="The Log Sequence Number processed during this run"),
  gcs_to_bq_watermark DATE OPTIONS(description="Watermark timestamp used for the GCS to BQ load"),
  bq_job_id STRING OPTIONS(description="The BigQuery Job ID for the load/merge operation"),
  bq_status STRING OPTIONS(description="Status of the BQ Job (SUCCESS/FAILED)"),
  bq_record_count INT64 OPTIONS(description="Number of rows processed/inserted"),
  error_message STRING OPTIONS(description="Error details if the job failed"),
  dag_status STRING OPTIONS(description="Overall status of the DAG task"),
  dag_end_time DATETIME OPTIONS(description="Timestamp when the DAG task completed"),
  load_type STRING OPTIONS(description="Merge or Append"),
  inserted_at DATETIME DEFAULT CURRENT_DATETIME() OPTIONS(description="Record insertion timestamp"),
  rows_inserted INT64,
  rows_updated INT64,
  rows_deleted INT64
)
PARTITION BY DATE(inserted_at)
CLUSTER BY dag_id, source_table_name