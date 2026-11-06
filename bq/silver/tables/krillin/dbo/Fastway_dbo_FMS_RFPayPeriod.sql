DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_FMS_RFPayPeriod`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_FMS_RFPayPeriod`
(
  NMId INT64,
  RF STRING NOT NULL,
  PayPeriodId INT64 NOT NULL,
  PeriodOpen DATETIME,
  TaxPerCentageAtClose FLOAT64,
  AllowancesApplied BOOL,
  AllowancesAppliedDate DATETIME,
  PeriodLocked BOOL,
  PeriodLockedDate DATETIME,
  BaseRateSalesAmount FLOAT64,
  BaseRateCouriers FLOAT64,
  BaseRateAmountApplied FLOAT64,
  ExportedToSAP BOOL,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(PeriodOpen)
OPTIONS(
  friendly_name="Fastway_dbo_FMS_RFPayPeriod",
  description="BigQuery table for oceania krillin Silver - Fastway_dbo_FMS_RFPayPeriod",
  labels=[("datasource", "oceania_krillin"), ("environment", "prod"), ("program", "dragonfly")]
);