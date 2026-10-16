DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_FMS_CFPayPeriodAlterations`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_FMS_CFPayPeriodAlterations`
(
  RfCode STRING NOT NULL,
  PayPeriodId INT64 NOT NULL,
  CF STRING NOT NULL,
  SystemType STRING NOT NULL,
  AllowDedId INT64 NOT NULL,
  Description STRING,
  Amount FLOAT64,
  IncTax BOOL,
  AllowanceOrDeduction STRING,
  IncludeInRunReport BOOL,
  ProductId INT64,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(ingestion_time);