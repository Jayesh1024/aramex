DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.working_DeleteMe_FastlabelItems`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.working_DeleteMe_FastlabelItems`
(
  LabelNo STRING,
  CountryCode INT64,
  CreateDate DATETIME,
  ItemId INT64,
  ConsignmentId INT64
);
