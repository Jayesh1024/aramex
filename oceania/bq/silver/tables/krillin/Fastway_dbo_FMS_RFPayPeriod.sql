CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_FMS_RFPayPeriod`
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