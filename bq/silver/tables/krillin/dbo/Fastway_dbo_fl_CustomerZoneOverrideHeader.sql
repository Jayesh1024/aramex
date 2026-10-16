DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_fl_CustomerZoneOverrideHeader`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_fl_CustomerZoneOverrideHeader`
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