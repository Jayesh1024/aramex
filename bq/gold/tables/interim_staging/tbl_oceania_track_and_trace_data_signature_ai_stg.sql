DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.InterimStaging_TrackAndTraceData_SignatureAI_Stg`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.InterimStaging_TrackAndTraceData_SignatureAI_Stg`
(
  TrackAndTraceId INT64,
  AILabel STRING,
  AIScore FLOAT64,
  AIVersion INT64,
  UserLabel STRING,
  ValidatedByUsername STRING,
  CourierNo STRING,
  FranchiseeCode STRING,
  ScanDate DATETIME,
  LastUpdatedOn DATETIME,
  TrainingLabel STRING
)
PARTITION BY DATE(LastUpdatedOn)
CLUSTER BY FranchiseeCode;
