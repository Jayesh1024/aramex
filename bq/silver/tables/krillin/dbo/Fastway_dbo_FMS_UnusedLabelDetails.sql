CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_FMS_UnusedLabelDetails`
(
  ReportId INT64 NOT NULL,
  Book STRING NOT NULL,
  DateSold DATETIME,
  LabelsPerBook INT64,
  LabelsUsed INT64,
  CustomerId INT64,
  ProductId INT64 NOT NULL,
  ingestion_time TIMESTAMP
)
PARTITION BY DATETIME_TRUNC(DateSold, MONTH);