CREATE OR REPLACE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_KPIGroupHead`
(
  GroupID FLOAT64 NOT NULL,
  GroupName STRING,
  Country FLOAT64,
  RFCode STRING,
  TypeCode STRING,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(ingestion_time);