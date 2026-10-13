CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.InterimStaging_TrackAndTraceData_SignatureAI_Stg`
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
