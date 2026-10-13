CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_BLK_ContainerManifestContents`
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