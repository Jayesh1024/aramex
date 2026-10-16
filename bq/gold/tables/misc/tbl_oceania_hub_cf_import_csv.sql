DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.hub_cf_import_csv`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.hub_cf_import_csv`
(
  Courier_HSK FLOAT64,
  RFCode STRING,
  CourierNumber STRING,
  Loaded TIMESTAMP,
  ProcessId INT64,
  RecordSource STRING
);
