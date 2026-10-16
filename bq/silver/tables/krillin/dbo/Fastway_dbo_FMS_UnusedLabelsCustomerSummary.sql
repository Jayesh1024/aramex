DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_FMS_UnusedLabelsCustomerSummary`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_FMS_UnusedLabelsCustomerSummary`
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