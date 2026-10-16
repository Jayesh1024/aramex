DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_FWFastlabel_ClickAndCollect_Stg`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_FWFastlabel_ClickAndCollect_Stg`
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
