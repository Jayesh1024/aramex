CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_FMS_UnusedLabelDetails`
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