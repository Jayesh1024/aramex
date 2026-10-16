DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_DLS_CustomerLinks`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_DLS_CustomerLinks`
(
  CountryCode FLOAT64 NOT NULL,
  OESCustomerID FLOAT64 NOT NULL,
  Franchise STRING NOT NULL,
  CourierNo STRING,
  CustomerNo INT64,
  CustomerID INT64,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(ingestion_time);