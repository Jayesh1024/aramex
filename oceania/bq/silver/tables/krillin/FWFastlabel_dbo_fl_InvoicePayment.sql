CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.FWFastlabel_dbo_fl_InvoicePayment`
(
  InvoicePaymentId INT64 NOT NULL,
  CountryId INT64,
  CustomerId INT64,
  InvoiceHeaderId INT64,
  JournalId INT64,
  Amount FLOAT64,
  UpdatedOn DATETIME,
  UpdatedBy STRING,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(UpdatedOn);