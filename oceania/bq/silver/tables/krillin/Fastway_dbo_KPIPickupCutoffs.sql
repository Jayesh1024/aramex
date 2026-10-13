CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_KPIPickupCutoffs`
(
  CountryCode FLOAT64 NOT NULL,
  RFCode STRING NOT NULL,
  CutoffTime STRING,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(ingestion_time);