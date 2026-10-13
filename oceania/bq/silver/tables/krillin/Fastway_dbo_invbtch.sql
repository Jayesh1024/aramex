CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_invbtch`
(
  BatchId FLOAT64,
  Date DATETIME,
  Time STRING,
  FromDate DATETIME,
  ToDate DATETIME,
  NumberOfInvoices FLOAT64,
  CountryCode INT64,
  Processing STRING,
  Info STRING,
  Released BOOL,
  IsOpen BYTES,
  LastExceptionNo FLOAT64,
  PricedAndPrinted BOOL,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(ingestion_time);