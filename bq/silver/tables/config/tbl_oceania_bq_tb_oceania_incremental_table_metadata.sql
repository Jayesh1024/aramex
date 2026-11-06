DROP TABLE IF EXISTS `${PROJECT_ID}.${AUDIT_DATASET_ID}.bq_tb_oceania_incremental_table_metadata`;
CREATE TABLE `${PROJECT_ID}.${AUDIT_DATASET_ID}.bq_tb_oceania_incremental_table_metadata`
(
  source_server_name STRING OPTIONS(description="Name of the source server"),
  source_database_name STRING OPTIONS(description="Source database name"),
  source_schema_name STRING OPTIONS(description="Source schema name"),
  source_table_name STRING OPTIONS(description="Source table name"),
  bronze_bq_dataset_name STRING OPTIONS(description="BigQuery dataset for Bronze layer"),
  bronze_bq_table_name STRING OPTIONS(description="BigQuery table for Bronze layer"),
  bronze_gcs_path STRING OPTIONS(description="GCS URI where raw files are stored"),
  silver_bq_dataset_name STRING OPTIONS(description="BigQuery dataset for Silver layer"),
  silver_bq_table_name STRING OPTIONS(description="BigQuery table for Silver layer"),
  primary_key STRING OPTIONS(description="Comma-separated primary keys for merging"),
  partition_key STRING OPTIONS(description="Column used for partitioning in BQ"),
  partition_format STRING OPTIONS(description="Format of the partition (e.g., YYYYMMDD)"),
  clustering_key STRING OPTIONS(description="Comma-separated clustering columns"),
  last_lsn STRING OPTIONS(description="Last Log Sequence Number processed"),
  gcs_to_bq_watermark DATE OPTIONS(description="Watermark for GCS to BQ sync"),
  load_type STRING OPTIONS(description="Merge or Append"),
  is_active BOOL DEFAULT TRUE OPTIONS(description="Flag to indicate if the table sync is active"),
  gcs_to_bq_watermark_hour INT64,
  is_transformation BOOL,
  transformation JSON,
  last_processed_read_timestamp TIMESTAMP,
  retention_config JSON,
  execution_phase STRING,
  del_execution_order INT64
)
CLUSTER BY source_server_name, source_table_name