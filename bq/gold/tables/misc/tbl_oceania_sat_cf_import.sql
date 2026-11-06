DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.sat_cf_import`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.sat_cf_import`
(
  Courier_HSK FLOAT64,
  RFCode STRING,
  CourierNumber STRING,
  Name STRING,
  ShortName STRING,
  CFName STRING,
  Address STRING,
  EmailAddress STRING,
  PhoneNumber STRING,
  MobileNumber STRING,
  BlackbayRouteId STRING,
  CourierGroup STRING,
  CFOwnershipModel STRING,
  Loaded TIMESTAMP,
  ProcessId INT64,
  RecordSource STRING,
  ValidFrom TIMESTAMP,
  ValidTo TIMESTAMP,
  IsCurrent INT64,
  Inactive STRING,
  ParcelConnectCFTerritory STRING
);
