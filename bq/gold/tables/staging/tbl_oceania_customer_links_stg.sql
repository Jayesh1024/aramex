DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_CustomerLinks_Stg`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_CustomerLinks_Stg`
(
  CustomerKey STRING,
  CustomerName STRING,
  CountryCode INT64,
  RFCode STRING,
  FMSCustomerID INT64,
  OESCustomerID INT64,
  IFSCustomerCode STRING,
  IFSCustomerType STRING
)
CLUSTER BY CountryCode, RFCode, FMSCustomerID, IFSCustomerCode;
