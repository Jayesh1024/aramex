CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.Staging_fl_MF_Interim_Stg`
(
  Label STRING,
  CountryId INT64,
  CreatedOn DATETIME,
  FromRf STRING,
  FromCf STRING,
  ToRf STRING,
  ToCf STRING,
  ToLocality STRING,
  ToPostalCode STRING,
  RealisedDate DATETIME,
  Zone STRING,
  CustomerId INT64
)
PARTITION BY DATE(CreatedOn)
CLUSTER BY CustomerId;
