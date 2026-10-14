CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.dv_SAL_Customer`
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
