CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_fl_PriceListZones`
(
  RFCode STRING NOT NULL,
  PriceList STRING NOT NULL,
  ProductId INT64 NOT NULL,
  Zone STRING NOT NULL,
  BaseAmount NUMERIC NOT NULL,
  Lastknowncost NUMERIC NOT NULL,
  PickupAmount NUMERIC NOT NULL,
  PriceProfile STRING NOT NULL,
  UpdatedOn DATETIME,
  UpdatedBy STRING,
  ingestion_time TIMESTAMP,
  PRIMARY KEY (RFCode, PriceList, ProductId, Zone) NOT ENFORCED
)
PARTITION BY DATE(ingestion_time)
OPTIONS(
  friendly_name="Fastway_dbo_fl_PriceListZones",
  description="BigQuery table for oceania Krillin Silver - Fastway_dbo_fl_PriceListZones",
  labels=[("datasource", "oceania_krillin"), ("environment", "prod"), ("goog-terraform-provisioned", "true"), ("program", "dragonfly")]
);