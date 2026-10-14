CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_KPIGroupDet`
(
  GroupID FLOAT64 NOT NULL,
  CFCode STRING NOT NULL,
  Country INT64,
  RFCode STRING,
  HasMatrix BOOL,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(ingestion_time);