DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_fl_CustomerZoneSatchelOverrides`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_fl_CustomerZoneSatchelOverrides`
(
  OverrideId INT64 NOT NULL,
  ProductId INT64 NOT NULL,
  Zone STRING NOT NULL,
  SatchelSize STRING NOT NULL,
  BaseAmount NUMERIC NOT NULL,
  PickupAmount NUMERIC NOT NULL,
  FixedOrPercentage STRING NOT NULL,
  UpdatedOn DATETIME,
  UpdatedBy STRING,
  ingestion_time TIMESTAMP,
  PRIMARY KEY (OverrideId, ProductId, Zone, SatchelSize) NOT ENFORCED
)
PARTITION BY DATE(ingestion_time)
OPTIONS(
  friendly_name="Fastway_dbo_fl_CustomerZoneSatchelOverrides",
  description="BigQuery table for oceania Krillin Silver - Fastway_dbo_fl_CustomerZoneSatchelOverrides",
  labels=[("datasource", "oceania_krillin"), ("environment", "prod"), ("goog-terraform-provisioned", "true"), ("program", "dragonfly")]
);