CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.Staging_LA_RuralOnforwards_Stg`
(
  CountryCode INT64,
  RF STRING,
  CF STRING,
  LabelNo STRING,
  Date DATETIME,
  Time STRING,
  Onforwards STRING,
  FileId INT64
)
PARTITION BY DATE(Date)
CLUSTER BY CountryCode, CF, LabelNo, RF;
