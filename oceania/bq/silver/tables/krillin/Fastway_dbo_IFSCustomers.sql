CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_IFSCustomers`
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