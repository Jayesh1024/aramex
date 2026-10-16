DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_LNK_Scan_Stg`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_LNK_Scan_Stg`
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
