CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_NonLocalKPIMatrix`
(
  CountryCode INT64 NOT NULL,
  PickupFranchise STRING NOT NULL,
  DeliveryFranchise STRING NOT NULL,
  Prefix STRING NOT NULL,
  Days INT64,
  GroupId FLOAT64 NOT NULL,
  EconomyDays INT64,
  PriorityDays INT64,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(ingestion_time);