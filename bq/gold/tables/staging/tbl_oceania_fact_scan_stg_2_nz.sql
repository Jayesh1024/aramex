CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.Staging_Fact_Scan_Stg2_NZ`
(
  LabelNo STRING,
  ScanDateTime DATETIME,
  ScanDate DATE,
  ScanType STRING,
  ScanStatus STRING,
  FranchiseeCode STRING,
  CourierNumber STRING,
  CountryName STRING,
  Latitude FLOAT64,
  Longitude FLOAT64
)
PARTITION BY ScanDate
CLUSTER BY CountryName, LabelNo, FranchiseeCode, CourierNumber;
