CREATE OR REPLACE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_FMS_InvoiceBooks_Stg`
(
  RFCode STRING,
  InvoiceNumber INT64,
  ProductId INT64,
  IssueOrReceipt STRING,
  Label STRING,
  CustomerId FLOAT64,
  CourierId STRING,
  NMId INT64
)
CLUSTER BY RFCode, InvoiceNumber, NMId;
