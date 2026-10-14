CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.Staging_Fact_KPI_Src_Stg`
(
  Id STRING,
  LabelNo STRING,
  CountryCode INT64,
  FranchiseeCode STRING,
  CourierNumber STRING,
  ScanDate DATE,
  ScanDateTime DATETIME,
  ScanType STRING,
  ScanStatus STRING,
  CreatedOn DATETIME,
  FromRf STRING,
  FromCf STRING,
  ToRf STRING,
  ToCf STRING,
  RealisedDate DATETIME,
  Zone STRING,
  ToLocality STRING,
  ToPostalCode STRING,
  CustomerId INT64,
  TrackAndTraceID INT64
)
DEFAULT COLLATE '';
