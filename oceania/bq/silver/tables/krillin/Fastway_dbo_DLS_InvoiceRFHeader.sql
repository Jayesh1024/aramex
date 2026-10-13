CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_DLS_InvoiceRFHeader`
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