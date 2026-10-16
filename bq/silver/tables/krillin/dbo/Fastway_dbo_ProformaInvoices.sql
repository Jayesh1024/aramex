DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_ProformaInvoices`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_ProformaInvoices`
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