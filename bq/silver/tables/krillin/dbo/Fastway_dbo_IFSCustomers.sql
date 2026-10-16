DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_IFSCustomers`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_IFSCustomers`
(
  CountryCode FLOAT64 NOT NULL,
  RFCode STRING NOT NULL,
  IFSCustomerCode STRING NOT NULL,
  CustomerType STRING NOT NULL,
  Name STRING,
  Address1 STRING,
  Address2 STRING,
  Address3 STRING,
  LastOrderNumber FLOAT64,
  Disabled BOOL,
  FMSCustomerId INT64,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(ingestion_time);