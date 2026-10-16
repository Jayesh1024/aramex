DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.FWFastlabel_dbo_fl_InvoicePayment`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.FWFastlabel_dbo_fl_InvoicePayment`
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