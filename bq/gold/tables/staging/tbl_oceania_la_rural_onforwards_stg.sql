DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_LA_RuralOnforwards_Stg`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_LA_RuralOnforwards_Stg`
(
  CountryCode INT64,
  RF STRING,
  CF STRING,
  LabelNo STRING,
  Date DATETIME,
  Time STRING,
  Onforwards STRING,
  FileId INT64
)
PARTITION BY DATE(Date)
CLUSTER BY CountryCode, CF, LabelNo, RF;
