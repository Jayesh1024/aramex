DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_FMS_CustomerCommisionOverride`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_FMS_CustomerCommisionOverride`
(
  NmId INT64 NOT NULL,
  RFCode STRING NOT NULL,
  Courier INT64 NOT NULL,
  ProductId INT64 NOT NULL,
  Percentage FLOAT64,
  UpdatedOn DATETIME,
  UpdatedBy STRING,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(UpdatedOn);