DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_CF_2`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_CF_2`
(
  Courier_HSK BYTES NOT NULL,
  RFCode STRING NOT NULL,
  CourierNumber STRING NOT NULL,
  Name STRING NOT NULL,
  ShortName STRING NOT NULL,
  CFName STRING NOT NULL,
  Address STRING,
  EmailAddress STRING,
  PhoneNumber STRING,
  MobileNumber STRING,
  BlackbayRouteId INT64,
  CourierGroup STRING,
  CFOwnershipModel STRING,
  Loaded DATETIME NOT NULL,
  ProcessId INT64 NOT NULL,
  RecordSource STRING NOT NULL,
  ValidFrom DATETIME NOT NULL,
  ValidTo DATETIME NOT NULL,
  IsCurrent INT64 NOT NULL,
  Inactive INT64,
  ParcelConnectCFTerritory STRING,
  PRIMARY KEY (Courier_HSK, ValidFrom) NOT ENFORCED
);
