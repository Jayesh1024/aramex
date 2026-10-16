DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_DLS_InvoiceRFHeader`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_DLS_InvoiceRFHeader`
(
  CountryCode FLOAT64 NOT NULL,
  InvoiceNumber FLOAT64 NOT NULL,
  RFCode STRING NOT NULL,
  CustomerNumber FLOAT64 NOT NULL,
  FMSCustomerNumber INT64,
  InvoiceAmtExGST FLOAT64,
  GSTAmt FLOAT64,
  AmountPaid FLOAT64,
  Balance FLOAT64,
  FullyPaid BOOL,
  PeriodStart DATETIME,
  PeriodEnd DATETIME,
  FSOInvoice BOOL,
  Released BOOL,
  RFInvoiceNumber INT64,
  RFLegalEntity INT64,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(PeriodStart);