CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_FMS_RFBatchingInvoiceLog`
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