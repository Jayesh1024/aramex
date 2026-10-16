CREATE OR REPLACE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_FMS_InvoiceBooks`
(
  RFCode STRING NOT NULL,
  InvoiceNumber INT64 NOT NULL,
  ProductId INT64 NOT NULL,
  IssueOrReceipt STRING NOT NULL,
  Label STRING NOT NULL,
  CustomerId FLOAT64,
  CourierId STRING,
  NMId INT64,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(ingestion_time);