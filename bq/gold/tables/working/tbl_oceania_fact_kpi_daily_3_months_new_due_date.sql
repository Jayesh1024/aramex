DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.working_Fact_KPI_Daily-3Months-NewDueDate`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.working_Fact_KPI_Daily-3Months-NewDueDate`
(
  LabelNo STRING NOT NULL,
  CountryCode INT64 NOT NULL,
  DueDate2 DATETIME
);
