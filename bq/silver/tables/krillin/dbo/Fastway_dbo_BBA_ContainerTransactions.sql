DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_BBA_ContainerTransactions`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_BBA_ContainerTransactions`
(
  CountryCode FLOAT64 NOT NULL,
  Container STRING NOT NULL,
  Action STRING NOT NULL,
  Date DATETIME NOT NULL,
  Time STRING NOT NULL,
  DateProcessed DATETIME NOT NULL,
  TimeProcessed STRING NOT NULL,
  Location STRING NOT NULL,
  Destination STRING NOT NULL,
  ParentBarcode STRING NOT NULL,
  ScanId INT64 NOT NULL,
  TotalTScans FLOAT64 NOT NULL,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(Date)
OPTIONS(
  friendly_name="Fastway_dbo_BBA_ContainerTransactions",
  description="BigQuery table for oceania krillin Silver - Fastway_dbo_BBA_ContainerTransactions",
  labels=[("datasource", "oceania_krillin"), ("environment", "prod"), ("goog-terraform-provisioned", "true"), ("program", "dragonfly")]
);