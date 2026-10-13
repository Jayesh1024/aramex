CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.Staging_CustomerCommissionOverride_Stg`
(
  CountryCode INT64,
  RFCode STRING,
  CustomerId INT64,
  ProductId INT64,
  Percentage FLOAT64,
  UpdatedOn DATETIME,
  UpdatedBy STRING
)
PARTITION BY DATE(UpdatedOn)
CLUSTER BY CountryCode, CustomerId;
