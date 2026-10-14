CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.Staging_FWFastlabel_ClickAndCollect_Stg`
(
  Id INT64,
  Label STRING,
  ToContactName STRING,
  ToStreetAddress STRING,
  ToLocality STRING,
  ToStateOrProvince STRING,
  ToPostalCode STRING,
  ToCountry STRING,
  ToPhoneNumber STRING,
  ToEmail STRING,
  WeightDead FLOAT64,
  WeightCubic FLOAT64,
  Length FLOAT64,
  Width FLOAT64,
  Height FLOAT64,
  FromRf STRING,
  FromStreetAddress STRING,
  FromLocality STRING,
  FromStateOrProvince STRING,
  FromPostalCode STRING,
  FromCountry STRING,
  FromPhoneNumber STRING,
  FromEmail STRING,
  CreatedOn DATETIME,
  CreatedBy STRING,
  Processed INT64,
  ProcessedOn DATETIME,
  ingestion_time DATETIME
)
PARTITION BY DATE(ingestion_time)
CLUSTER BY Id;
