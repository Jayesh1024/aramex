DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_LabelMaster_Stg`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_LabelMaster_Stg`
(
  LabelNo STRING,
  CountryCode INT64,
  Electronic_CustomerType STRING,
  Electronic_CustomerID STRING,
  Electronic_Reference STRING,
  FastLabel_ConsignmentID INT64,
  FastLabel_DestinationRF STRING,
  Distribution_Date DATETIME,
  Distribution_FranchiseeCode STRING,
  KPI_PickupOK INT64,
  KPI_DeliveryOK INT64,
  KPI_LatePickup INT64,
  KPI_LateDelivery INT64,
  KPI_DelRF STRING,
  KPI_PicRF STRING,
  FMSCustomerID INT64,
  FMSRfID STRING,
  OES_CustomerId INT64,
  KPI_ExpectedDelivery DATETIME,
  KPI_ExceptionScan STRING,
  PrintedOn DATETIME,
  EbayClickCollect STRING,
  HasSubscriptions INT64,
  UploadDate DATETIME
)
PARTITION BY DATE(UploadDate)
CLUSTER BY CountryCode, LabelNo, KPI_PickupOK, KPI_DeliveryOK;
