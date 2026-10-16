DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_fl_MF_Interim_Stg`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_fl_MF_Interim_Stg`
(
  Label STRING,
  CountryId INT64,
  CreatedOn DATETIME,
  FromRf STRING,
  FromCf STRING,
  ToRf STRING,
  ToCf STRING,
  ToLocality STRING,
  ToPostalCode STRING,
  RealisedDate DATETIME,
  Zone STRING,
  CustomerId INT64
)
PARTITION BY DATE(CreatedOn)
CLUSTER BY CustomerId;
