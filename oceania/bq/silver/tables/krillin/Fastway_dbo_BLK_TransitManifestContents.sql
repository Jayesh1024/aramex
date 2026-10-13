CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_BLK_TransitManifestContents`
(
  TransitManifestId INT64 NOT NULL,
  ContainerManifestId INT64 NOT NULL,
  ContainerManiSequenceNo INT64 NOT NULL,
  ingestion_time TIMESTAMP,
  PRIMARY KEY (TransitManifestId, ContainerManifestId) NOT ENFORCED
)
PARTITION BY DATE(ingestion_time)
OPTIONS(
  friendly_name="Fastway_dbo_BLK_TransitManifestContents",
  description="BigQuery table for oceania Krillin Silver - Fastway_dbo_BLK_TransitManifestContents",
  labels=[("datasource", "oceania_krillin"), ("environment", "prod"), ("goog-terraform-provisioned", "true"), ("program", "dragonfly")]
);