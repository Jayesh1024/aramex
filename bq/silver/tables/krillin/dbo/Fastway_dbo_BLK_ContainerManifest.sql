CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_BLK_ContainerManifest`
(
  ContainerManifestId INT64,
  ContainerId INT64,
  ContainerBarcode STRING,
  Location STRING,
  Destination STRING,
  TotalParcels INT64,
  Status STRING,
  ActionDate DATETIME,
  IsMixed BOOL,
  MixedUnknownDest INT64,
  CurrentLocation STRING,
  CountryCode INT64,
  Sortation BOOL,
  SortationStatus STRING,
  SortationOpen DATETIME,
  SortationClosed DATETIME,
  ingestion_time TIMESTAMP,
  PRIMARY KEY (ContainerManifestId) NOT ENFORCED
)
PARTITION BY DATE(ingestion_time)
OPTIONS(
  friendly_name="Fastway_dbo_BLK_ContainerManifest",
  description="BigQuery table for oceania Krillin Silver - Fastway_dbo_BLK_ContainerManifest",
  labels=[("datasource", "oceania_krillin"), ("environment", "prod"), ("program", "dragonfly")]
);