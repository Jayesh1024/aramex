CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_LA_RuralOnforwards`
(
  Country INT64 NOT NULL,
  RF STRING NOT NULL,
  Courier STRING NOT NULL,
  Label STRING NOT NULL,
  Date DATETIME NOT NULL,
  Time STRING NOT NULL,
  Onforwards STRING NOT NULL,
  FileId INT64,
  ingestion_time TIMESTAMP
)
PARTITION BY DATETIME_TRUNC(Date, MONTH);