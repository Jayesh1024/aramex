CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.Staging_IFSCustomers_Stg`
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
