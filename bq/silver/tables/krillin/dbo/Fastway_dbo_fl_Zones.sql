CREATE OR REPLACE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_fl_Zones`
(
  CountryId INT64 NOT NULL,
  ZoneCode STRING,
  Description STRING NOT NULL,
  Type STRING NOT NULL,
  DomOrInt STRING,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(ingestion_time);