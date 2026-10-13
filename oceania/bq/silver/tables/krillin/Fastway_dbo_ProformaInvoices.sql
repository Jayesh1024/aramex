CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_ProformaInvoices`
(
  CountryCode FLOAT64 NOT NULL,
  RFCode STRING NOT NULL,
  System STRING,
  RFInvoiceNo INT64 NOT NULL,
  DLSInvoiceNo INT64,
  CF STRING,
  CustomerNo INT64,
  CustomerWebFMS INT64,
  CustomerIdOES INT64,
  Amount FLOAT64,
  DateAdded DATETIME,
  Banked BOOL,
  Parameters STRING,
  Deleted BOOL,
  DeletedBy FLOAT64,
  DeletedDate DATETIME,
  HiddenbyRF BOOL,
  FMSInvoiceifHidden INT64,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(DateAdded);