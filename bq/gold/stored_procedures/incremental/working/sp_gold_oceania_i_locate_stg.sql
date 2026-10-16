CREATE OR REPLACE PROCEDURE `${PROJECT_ID}.${SP_DATASET_ID}.sp_load_working_Load_iLocate_Stg`(
  NextID INT64
)
BEGIN
  DECLARE EndID INT64;

  SET EndID = NextID  + 4000000;

  INSERT INTO `${PROJECT_ID}.${TARGET_DATASET_ID}.working_Load_iLocate_Stg`
  SELECT
  ID, iLocate 
  FROM `${PROJECT_ID}.${VEGETA_SILVER_DATASET_ID}.FastwayReports_dbo_TrackAndTraceData`
  WHERE ID > NextID AND ID  <= EndID
  AND IFNULL(iLocate,'') != ''
  ;

END;