CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_fl_CustomerZoneOverrides`
(
  OverrideId INT64 NOT NULL,
  ProductId INT64 NOT NULL,
  Zone STRING NOT NULL,
  BaseAmount NUMERIC NOT NULL,
  PickupAmount NUMERIC NOT NULL,
  DeliveryAmount NUMERIC NOT NULL,
  FixedOrPercentage STRING NOT NULL,
  ApplyToExcess BOOL NOT NULL,
  PricingProfile STRING NOT NULL,
  UpdatedOn DATETIME,
  UpdatedBy STRING,
  ingestion_time TIMESTAMP,
  PRIMARY KEY (OverrideId, ProductId, Zone) NOT ENFORCED
)
PARTITION BY DATE(ingestion_time)
OPTIONS(
  friendly_name="Fastway_dbo_fl_CustomerZoneOverrides",
  description="BigQuery table for oceania Krillin Silver - Fastway_dbo_fl_CustomerZoneOverrides",
  labels=[("datasource", "oceania_krillin"), ("environment", "prod"), ("goog-terraform-provisioned", "true"), ("program", "dragonfly")]
);