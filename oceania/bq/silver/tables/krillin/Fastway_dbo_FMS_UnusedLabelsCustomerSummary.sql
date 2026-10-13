CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_FMS_UnusedLabelsCustomerSummary`
(
  ReportId INT64 NOT NULL,
  CustomerId INT64 NOT NULL,
  ProductId INT64 NOT NULL,
  LabelsPerBook INT64,
  TotalBooksSold INT64,
  TotalLabelsSold INT64,
  TotalLabelsUsed INT64,
  TotalFullBooksNotRedeemed INT64,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(ingestion_time);