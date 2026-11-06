DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_tsections`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_tsections`
(
  TSLabelNo STRING,
  TSFranchise STRING,
  TSPickupDelivery STRING,
  TSStatus STRING,
  TSCourierNo STRING,
  TSDate DATETIME,
  TSCountryCode INT64,
  TSRecordId INT64 NOT NULL,
  TSCourierDate DATETIME,
  CourierTime STRING NOT NULL,
  TSFileNumber INT64,
  TSCageId STRING,
  TSiLocate STRING,
  TSPacketActionMessageId INT64,
  TSContainer STRING,
  TSContainerTransactionId INT64,
  TSLatitude NUMERIC,
  TSLongitude NUMERIC,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(TSDate)
OPTIONS(
  friendly_name="Fastway_dbo_tsections",
  description="BigQuery table for oceania krillin Silver - Fastway_dbo_tsections",
  labels=[("datasource", "oceania_krillin"), ("environment", "prod"), ("goog-terraform-provisioned", "true"), ("program", "dragonfly")]
);