CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_KPIExcludedDates`
(
  Country FLOAT64 NOT NULL,
  Franchise STRING NOT NULL,
  Date DATETIME NOT NULL,
  Comment STRING,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(Date);