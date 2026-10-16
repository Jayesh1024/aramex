DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.working_AdHoc_LoadControl`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.working_AdHoc_LoadControl`
(
  RecordSource STRING NOT NULL,
  LastValue STRING
);
