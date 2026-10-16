DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.working_Offline_Customer_Audit_Report_LabelRanges`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.working_Offline_Customer_Audit_Report_LabelRanges`
(
  StartLabel STRING,
  EndLabel STRING,
  CustomerName STRING
);
