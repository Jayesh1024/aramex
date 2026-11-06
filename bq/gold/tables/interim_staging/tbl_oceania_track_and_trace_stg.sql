DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.InterimStaging_TrackAndTrace_Stg`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.InterimStaging_TrackAndTrace_Stg`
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
