CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.dbo_KPIImpactCodes`
(
  CountryCode INT64,
  ScanStatus STRING,
  CF STRING,
  RF STRING,
  Mile STRING,
  DateStart DATETIME,
  DateEnd DATETIME
)
PARTITION BY DATE(DateStart)
CLUSTER BY CountryCode, ScanStatus, RF, CF;
