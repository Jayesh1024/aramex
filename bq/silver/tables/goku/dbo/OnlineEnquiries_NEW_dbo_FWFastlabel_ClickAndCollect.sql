DROP TABLE IF EXISTS `${PROJECT_ID}.${GOKU_SILVER_DATASET_ID}.OnlineEnquiries_NEW_dbo_FWFastlabel_ClickAndCollect`;
CREATE TABLE `${PROJECT_ID}.${GOKU_SILVER_DATASET_ID}.OnlineEnquiries_NEW_dbo_FWFastlabel_ClickAndCollect`
(
  Id INT64 NOT NULL,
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
  Processed BOOL,
  ProcessedOn DATETIME,
  StoreIdentifier STRING,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(CreatedOn);