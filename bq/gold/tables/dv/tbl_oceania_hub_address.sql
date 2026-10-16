DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_HUB_Address`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_HUB_Address`
(
  Address_HSK BYTES OPTIONS(description="Cryptographic hash key serving as the primary surrogate key for a unique address entity."),
  AddressKey STRING OPTIONS(description="Natural business identifier or normalized string representation of the address used to generate the hash."),
  Loaded DATETIME OPTIONS(description="Timestamp when the address record was loaded into the target data warehouse pipeline."),
  ProcessId INT64 OPTIONS(description="Background ETL or batch process execution ID."),
  RecordSource STRING OPTIONS(description="Source application or database module name that identified the distinct address.")
)
PARTITION BY DATE(Loaded)
CLUSTER BY ProcessId;
