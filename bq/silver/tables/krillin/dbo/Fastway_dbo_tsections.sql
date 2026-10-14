CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_tsections`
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