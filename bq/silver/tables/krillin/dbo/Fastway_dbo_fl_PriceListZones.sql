DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_fl_PriceListZones`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_fl_PriceListZones`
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