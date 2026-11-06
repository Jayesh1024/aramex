DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_CustomerCommissionOverride_Stg`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_CustomerCommissionOverride_Stg`
(
  CountryCode INT64,
  RFCode STRING,
  CustomerId INT64,
  ProductId INT64,
  Percentage FLOAT64,
  UpdatedOn DATETIME,
  UpdatedBy STRING
)
PARTITION BY DATE(UpdatedOn)
CLUSTER BY CountryCode, CustomerId;
