CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.dv_HUB_Account`
(
  Account_HSK BYTES,
  CustomerType STRING,
  CustomerCode STRING,
  Loaded DATETIME,
  ProcessId INT64,
  RecordSource STRING
)
PARTITION BY DATE(Loaded)
CLUSTER BY ProcessId;
