CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_FMS_BudgetExpenses`
(
  COuntry FLOAT64,
  Franchise STRING NOT NULL,
  Year DATETIME NOT NULL,
  Heading1 STRING,
  Heading2 STRING,
  Heading3 STRING,
  Heading4 STRING,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(Year);