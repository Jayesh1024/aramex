CREATE OR REPLACE PROCEDURE `${PROJECT_ID}.${SP_DATASET_ID}.sp_load_Staging_BLK_ContainerManifestContents_Stg`(
  IN LastScanDate DATETIME,
  IN Min_ManifestID INT64
)
BEGIN
  INSERT INTO `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_BLK_ContainerManifestContents_Stg`
  SELECT MC.ContainerManifestId
        ,LabelNo
        ,ScanDate
        ,ScanUserId
        ,MC.Destination
        ,MixedManifestId
        ,Weight
        ,CF
  FROM `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_BLK_ContainerManifestContents` MC 
  WHERE ScanDate > LastScanDate AND MC.ContainerManifestId > Min_ManifestID
  ORDER BY ScanDate
  ;

END