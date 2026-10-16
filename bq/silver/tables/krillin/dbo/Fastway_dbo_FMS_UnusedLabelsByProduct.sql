DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_FMS_UnusedLabelsByProduct`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_FMS_UnusedLabelsByProduct`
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