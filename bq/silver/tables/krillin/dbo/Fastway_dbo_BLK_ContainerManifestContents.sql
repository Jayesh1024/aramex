DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_BLK_ContainerManifestContents`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_BLK_ContainerManifestContents`
(
  ContainerManifestId INT64,
  LabelNo STRING,
  ScanDate DATETIME,
  ScanUserId INT64,
  Destination STRING,
  MixedManifestId INT64,
  Weight FLOAT64,
  CF STRING,
  ingestion_time TIMESTAMP,
  PRIMARY KEY (ContainerManifestId, LabelNo) NOT ENFORCED
)
PARTITION BY DATE(ingestion_time)
OPTIONS(
  friendly_name="Fastway_dbo_BLK_ContainerManifestContents",
  description="BigQuery table for oceania Krillin Silver - Fastway_dbo_BLK_ContainerManifestContents",
  labels=[("datasource", "oceania_krillin"), ("environment", "prod"), ("program", "dragonfly")]
);