CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_FMS_UnusedLabelsByProduct`
(
  ReportId INT64 NOT NULL,
  ProductId INT64 NOT NULL,
  TotalBooks INT64,
  LabelsPerBook INT64,
  TotalLabelsSold INT64,
  TotalRedeemedLabels INT64,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(ingestion_time);