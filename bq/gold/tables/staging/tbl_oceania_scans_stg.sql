DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_Scans_Stg`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_Scans_Stg`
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
