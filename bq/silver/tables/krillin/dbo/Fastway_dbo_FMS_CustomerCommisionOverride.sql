CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_FMS_CustomerCommisionOverride`
(
  NmId INT64 NOT NULL,
  RFCode STRING NOT NULL,
  Courier INT64 NOT NULL,
  ProductId INT64 NOT NULL,
  Percentage FLOAT64,
  UpdatedOn DATETIME,
  UpdatedBy STRING,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(UpdatedOn);