CREATE OR REPLACE PROCEDURE `${PROJECT_ID}.${SP_DATASET_ID}.sp_load_Staging_BLK_ContainerManifestContents_Stg_Hist`()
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
  WHERE ScanDate > '2023-05-01 00:00:00' AND MC.ContainerManifestId > 65000
  ORDER BY ScanDate
  ;

END


