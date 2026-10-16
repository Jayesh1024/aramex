DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.working_DeleteMe_AllocationHistoryItems`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.working_DeleteMe_AllocationHistoryItems`
(
  LabelNo STRING,
  CountryCode INT64,
  CreateDate DATETIME,
  GroupTransId STRING
);
