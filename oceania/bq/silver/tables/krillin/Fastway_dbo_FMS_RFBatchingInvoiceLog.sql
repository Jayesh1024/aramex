CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_FMS_RFBatchingInvoiceLog`
(
  CountryCode INT64 NOT NULL,
  BatchID FLOAT64 NOT NULL,
  InvoiceNo FLOAT64 NOT NULL,
  FromRF STRING NOT NULL,
  ToRF STRING,
  Paid BOOL,
  RemittedAmount FLOAT64,
  InvoiceDate DATETIME,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(InvoiceDate);