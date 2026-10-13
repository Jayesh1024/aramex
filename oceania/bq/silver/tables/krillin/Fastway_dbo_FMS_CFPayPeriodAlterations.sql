CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_FMS_CFPayPeriodAlterations`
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