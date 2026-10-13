CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.FastLabelServer_dbo_ConsignmentLabel`
(
  CountryId INT64 NOT NULL,
  CustomerId INT64 NOT NULL,
  Id INT64 NOT NULL,
  Version INT64,
  ConsignmentItemId INT64,
  LabelNumber STRING,
  ProductId INT64,
  Colour STRING,
  Price FLOAT64,
  GST FLOAT64,
  Total FLOAT64,
  InvoiceNo INT64,
  TransId INT64,
  PrintedCount INT64,
  PrintedOn DATETIME,
  PrintedBy STRING,
  UpdatedOn DATETIME,
  UpdatedBy STRING,
  CreatedOn DATETIME,
  CreatedBy STRING,
  TrackingBatchNo INT64,
  ServerRecordId INT64,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(CreatedOn);