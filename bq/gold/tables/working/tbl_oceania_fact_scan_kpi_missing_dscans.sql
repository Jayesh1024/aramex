DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.working_FactScanKPI_MissingDscans`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.working_FactScanKPI_MissingDscans`
(
  LabelNo STRING NOT NULL,
  FirstScanDate DATETIME,
  UploadDate DATE,
  ScanDate DATETIME NOT NULL,
  ScanType STRING NOT NULL,
  FirstScanRF STRING,
  FirstScanCF STRING,
  FirstScanType STRING,
  FirstScanStatus STRING,
  FirstDscanDate DATETIME,
  FirstDscanRF STRING,
  FirstDscanCF STRING,
  FirstDscanStatus STRING,
  FirstDeliveryDate DATETIME,
  FirstDeliveryRF STRING,
  FirstDeliveryCF STRING,
  FirstDeliveryScanType STRING,
  FirstDeliveryScanStatus STRING,
  LastDeliveryDate DATETIME,
  LastDeliveryRF STRING,
  LastDeliveryCF STRING,
  LastDeliveryScanType STRING,
  LastDeliveryScanStatus STRING
);
