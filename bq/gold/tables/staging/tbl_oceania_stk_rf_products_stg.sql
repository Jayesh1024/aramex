DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_STK_RFProducts_Stg`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_STK_RFProducts_Stg`
(
  RFCode STRING,
  ProductId INT64,
  QtyOnHand INT64,
  QtyOnOrder INT64,
  DeliveryPrice FLOAT64,
  PickupPrice FLOAT64,
  CommisionPercentage FLOAT64,
  IncludesGst INT64,
  FMSBookPrice FLOAT64,
  ProductType STRING,
  SalesRepCommissionPercentage FLOAT64,
  LocalPickup INT64,
  UpdatedOn DATETIME,
  UpdatedBy STRING
)
PARTITION BY DATE(UpdatedOn)
CLUSTER BY RFCode, ProductId, ProductType;
