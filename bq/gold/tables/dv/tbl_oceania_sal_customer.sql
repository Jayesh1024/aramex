DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAL_Customer`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAL_Customer`
(
  Customer_HSK BYTES,
  CustomerKey STRING,
  CustomerType STRING,
  IFSCustomerType STRING,
  CustomerID STRING,
  CountryName STRING,
  RFCode STRING,
  Loaded DATETIME,
  ProcessId INT64,
  RecordSource STRING,
  RecordSourceId INT64
)
PARTITION BY DATE(Loaded)
CLUSTER BY CountryName, CustomerType, RFCode, CustomerID;
