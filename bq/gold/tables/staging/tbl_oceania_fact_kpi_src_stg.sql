DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_Fact_KPI_Src_Stg`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_Fact_KPI_Src_Stg`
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
