CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_fl_CustomerZoneOverrideHeader`
(
  OverrideId INT64 NOT NULL,
  CountryId INT64,
  CustomerId INT64,
  FromDate DATETIME,
  ToDate DATETIME,
  Disabled BOOL,
  UpdatedOn DATETIME,
  UpdatedBy STRING,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(FromDate);