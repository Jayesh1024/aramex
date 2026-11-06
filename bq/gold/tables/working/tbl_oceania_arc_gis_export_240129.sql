DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.working_ArcGIS_Export_240129`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.working_ArcGIS_Export_240129`
(
  LabelNo STRING NOT NULL,
  CustomerName STRING,
  ParcelCubicWeight FLOAT64,
  ParcelWeight FLOAT64,
  Price FLOAT64,
  FMSPickupPrice FLOAT64,
  FMSDeliveryPrice FLOAT64,
  MfPickpPrice FLOAT64,
  MfDeliveryPrice FLOAT64,
  DelAddress1 STRING,
  DelAddress2 STRING,
  DelTown STRING,
  DelPostcode STRING,
  ToLat FLOAT64,
  ToLng FLOAT64,
  FirstDeliveryRF STRING
);
