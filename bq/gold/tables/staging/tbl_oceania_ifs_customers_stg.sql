DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_IFSCustomers_Stg`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_IFSCustomers_Stg`
(
  CountryCode FLOAT64,
  RFCode STRING,
  IFSCustomerCode STRING,
  CustomerType STRING,
  Name STRING,
  Address1 STRING,
  Address2 STRING,
  Address3 STRING,
  LastOrderNumber FLOAT64,
  Disabled INT64
)
CLUSTER BY RFCode, CustomerType;
