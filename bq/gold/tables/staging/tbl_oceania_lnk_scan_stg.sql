CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.Staging_LNK_Scan_Stg`
(
  RowID STRING,
  Scan_HSK BYTES,
  FranchiseeCode_HSK BYTES,
  Courier_HSK BYTES,
  LabelNo_HSK BYTES,
  Location_HSK BYTES,
  ScanStatus_HSK BYTES,
  FranchiseeCode STRING,
  CourierNumber STRING,
  LabelNo STRING,
  Latitude FLOAT64,
  Longitude FLOAT64,
  ScanStatus STRING,
  CountryName STRING,
  ScanDate DATETIME,
  ScanType STRING,
  Loaded DATETIME,
  ProcessId INT64,
  RecordSource STRING,
  RecordSourceId INT64,
  TrackAndTraceID INT64,
  iLocate STRING,
  Signature STRING,
  UploadDate DATE,
  ProductId INT64
)
PARTITION BY DATE(ScanDate)
CLUSTER BY CountryName, FranchiseeCode, ScanStatus;
