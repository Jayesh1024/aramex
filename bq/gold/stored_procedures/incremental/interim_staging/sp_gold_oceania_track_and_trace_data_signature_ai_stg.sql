CREATE OR REPLACE PROCEDURE `${PROJECT_ID}.${SP_DATASET_ID}.sp_load_InterimStaging_TrackAndTraceData_SignatureAI_Stg`(
  LastUpdateDate DATETIME
)
BEGIN
  INSERT INTO `${PROJECT_ID}.${TARGET_DATASET_ID}.InterimStaging_TrackAndTraceData_SignatureAI_Stg`
  SELECT TrackAndTraceId
        ,AILabel
        ,AIScore
        ,AIVersion
        ,UserLabel
        ,ValidatedByUsername
        ,CourierNo
        ,FranchiseeCode
        ,ScanDate
        ,LastUpdatedOn
        ,TrainingLabel
    FROM `${PROJECT_ID}.${VEGETA_SILVER_DATASET_ID}.FastwayReports_dbo_TrackAndTraceData_SignatureAI`
  WHERE LastUpdatedOn > LastUpdateDate
  ;

END;