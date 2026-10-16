DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.FastLabelServer_dbo_CustomerMap`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.FastLabelServer_dbo_CustomerMap`
(
  CountryId INT64 NOT NULL,
  CustomerId INT64 NOT NULL,
  WebCustomerId INT64 NOT NULL,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(ingestion_time);