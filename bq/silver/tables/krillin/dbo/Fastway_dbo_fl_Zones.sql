CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_fl_Zones`
(
  CountryId INT64 NOT NULL,
  ZoneCode STRING,
  Description STRING NOT NULL,
  Type STRING NOT NULL,
  DomOrInt STRING,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(ingestion_time);