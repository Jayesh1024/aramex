DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_LoadControl`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_LoadControl`
(
  RecordSource STRING NOT NULL,
  DatasetName STRING NOT NULL,
  ColumnName STRING NOT NULL,
  Description STRING NOT NULL,
  LastValue STRING,
  DestinationTable STRING,
  JobName STRING
);
