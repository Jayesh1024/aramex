CREATE OR REPLACE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_HUB_Account`
(
  Account_HSK BYTES,
  CustomerType STRING,
  CustomerCode STRING,
  Loaded DATETIME,
  ProcessId INT64,
  RecordSource STRING
)
PARTITION BY DATE(Loaded)
CLUSTER BY ProcessId;
