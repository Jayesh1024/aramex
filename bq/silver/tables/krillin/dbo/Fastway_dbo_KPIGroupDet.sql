CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_KPIGroupDet`
(
  GroupID FLOAT64 NOT NULL,
  CFCode STRING NOT NULL,
  Country INT64,
  RFCode STRING,
  HasMatrix BOOL,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(ingestion_time);