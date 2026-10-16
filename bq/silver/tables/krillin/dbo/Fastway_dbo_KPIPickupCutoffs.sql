CREATE OR REPLACE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_KPIPickupCutoffs`
(
  CountryCode FLOAT64 NOT NULL,
  RFCode STRING NOT NULL,
  CutoffTime STRING,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(ingestion_time);