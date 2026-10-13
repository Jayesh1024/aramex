CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.Staging_Scans_Stg`
(
  RowID STRING,
  FranchiseeCode STRING,
  CourierNo STRING,
  LabelNo STRING,
  CountryName STRING,
  ScanDate DATETIME,
  ScanType STRING,
  ScanStatus STRING,
  ProductId INT64,
  Latitude FLOAT64,
  Longitude FLOAT64,
  RecordSourceId INT64,
  RecordSource STRING,
  Loaded DATETIME,
  ProcessId INT64,
  TrackAndTraceID INT64,
  iLocate STRING,
  Signature STRING,
  UploadDate DATE
)
PARTITION BY DATE(ScanDate)
CLUSTER BY CourierNo, LabelNo, CountryName, ScanDate;
