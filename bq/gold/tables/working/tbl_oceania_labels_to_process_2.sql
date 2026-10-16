DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.working_LabelsToProcess2`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.working_LabelsToProcess2`
(
  LabelNo_HSK BYTES,
  LabelNo STRING,
  Pickup_Address_HSK BYTES,
  Delivery_Address_HSK BYTES,
  UpdateId INT64,
  InsertId INT64
);
