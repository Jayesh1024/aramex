CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_KPIGroupHead`
(
  GroupID FLOAT64 NOT NULL,
  GroupName STRING,
  Country FLOAT64,
  RFCode STRING,
  TypeCode STRING,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(ingestion_time);