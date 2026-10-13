CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.InterimStaging_TrackAndTrace_Stg`
(
  ID INT64,
  RecordId INT64,
  CountryCode INT64,
  FranchiseeCode STRING,
  ScanType STRING,
  ScanStatus STRING,
  LabelNo STRING,
  ScanDate DATETIME,
  CourierNo STRING,
  CountryName STRING,
  UploadDate DATETIME,
  RecordCreateDate DATETIME,
  iLocate STRING,
  ProductId INT64,
  Latitude FLOAT64,
  Longitude FLOAT64,
  Signature STRING
)
PARTITION BY DATE(ScanDate)
CLUSTER BY CountryCode, ID, FranchiseeCode, LabelNo;
