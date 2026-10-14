CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_fl_ServiceZoneSatchelOverrides`
(
  OverrideId INT64 NOT NULL,
  ServiceItemId INT64 NOT NULL,
  Zone STRING NOT NULL,
  SatchelSize STRING NOT NULL,
  PickupAmount FLOAT64,
  ServiceCommission FLOAT64,
  ServiceAmount FLOAT64,
  FixedOrPercentage STRING,
  UpdatedOn DATETIME,
  UpdatedBy STRING,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(UpdatedOn);