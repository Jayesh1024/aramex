DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_TrackAndTrace_Stg`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_TrackAndTrace_Stg`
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
