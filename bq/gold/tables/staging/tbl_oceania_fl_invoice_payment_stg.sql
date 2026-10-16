DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_fl_InvoicePayment_Stg`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_fl_InvoicePayment_Stg`
(
  InvoicePaymentId INT64,
  CountryId INT64,
  CustomerId INT64,
  InvoiceHeaderId INT64,
  JournalId INT64,
  Amount FLOAT64,
  UpdatedOn DATETIME,
  UpdatedBy STRING
)
PARTITION BY DATE(UpdatedOn)
CLUSTER BY CountryId, CustomerId;
