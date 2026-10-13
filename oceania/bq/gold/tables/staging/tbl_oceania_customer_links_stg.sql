CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.Staging_CustomerLinks_Stg`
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
