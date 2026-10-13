CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_FMS_InvoiceBooks`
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