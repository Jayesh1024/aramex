DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_BLK_Container`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_BLK_Container`
(
  CountryId INT64 NOT NULL,
  ContainerId INT64 NOT NULL,
  ContainerBarcode STRING NOT NULL,
  CurrentStatus STRING NOT NULL,
  CurrentLocation STRING NOT NULL,
  CurrentDestination STRING NOT NULL,
  LastScanId INT64 NOT NULL,
  LastActionDate DATETIME NOT NULL,
  LastActionUserId INT64 NOT NULL,
  ingestion_time TIMESTAMP OPTIONS(description="System metadata column used for time-partitioning"),
  PRIMARY KEY (ContainerId) NOT ENFORCED
)
PARTITION BY DATE(ingestion_time)
OPTIONS(
  friendly_name="Fastway_dbo_BLK_Container",
  description="BigQuery table for oceania Krillin Silver - Fastway_dbo_BLK_Container",
  labels=[("datasource", "oceania_krillin"), ("environment", "prod"), ("goog-terraform-provisioned", "true"), ("program", "dragonfly")]
);