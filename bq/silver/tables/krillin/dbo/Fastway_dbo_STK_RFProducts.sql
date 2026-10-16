DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_STK_RFProducts`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_STK_RFProducts`
(
  RFCode STRING NOT NULL,
  ProductId INT64 NOT NULL,
  QtyOnHand INT64,
  QtyOnOrder INT64,
  DeliveryPrice FLOAT64,
  PickupPrice FLOAT64,
  CommisionPercentage FLOAT64,
  IncludesGst BOOL,
  FMSBookPrice FLOAT64,
  ProductType STRING,
  SalesRepCommissionPercentage FLOAT64,
  LocalPickup BOOL,
  UpdatedOn DATETIME,
  UpdatedBy STRING,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(UpdatedOn);