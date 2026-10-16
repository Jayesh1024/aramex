DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_BLK_ContainerManifestContents_Stg`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_BLK_ContainerManifestContents_Stg`
(
  ContainerManifestId INT64,
  LabelNo STRING,
  ScanDate DATETIME,
  ScanUserId INT64,
  Destination STRING,
  MixedManifestId INT64,
  Weight FLOAT64,
  CF STRING
)
PARTITION BY DATE(ScanDate)
CLUSTER BY ContainerManifestId, CF, LabelNo;
