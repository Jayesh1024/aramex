CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_FMS_LookUpTableDetail`
(
  NMId INT64 NOT NULL,
  HeaderCode STRING NOT NULL,
  ItemCode STRING NOT NULL,
  Description STRING,
  RFCode STRING NOT NULL,
  CreditTermsDays INT64,
  DaysAfterEOM INT64,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(ingestion_time);