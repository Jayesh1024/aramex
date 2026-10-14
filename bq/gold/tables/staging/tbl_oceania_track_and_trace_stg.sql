CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.Staging_TrackAndTrace_Stg`
(
  ID INT64 NOT NULL,
  RecordId INT64,
  CountryCode INT64,
  FranchiseeCode STRING NOT NULL,
  ScanType STRING NOT NULL,
  ScanStatus STRING,
  LabelNo STRING NOT NULL,
  ScanDate DATETIME NOT NULL,
  CourierNo STRING NOT NULL,
  CountryName STRING,
  UploadDate DATETIME,
  RecordCreateDate DATETIME NOT NULL,
  iLocate STRING,
  ProductId INT64,
  Latitude FLOAT64,
  Longitude FLOAT64
);
