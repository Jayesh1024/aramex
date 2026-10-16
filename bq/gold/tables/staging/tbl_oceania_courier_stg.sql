DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_Courier_Stg`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_Courier_Stg`
(
  RFCode STRING,
  CourierNumber STRING,
  Name STRING,
  ShortName STRING,
  CFName STRING,
  Address1 STRING,
  Address2 STRING,
  Address3 STRING,
  Address4 STRING,
  EmailAddress STRING,
  PhoneNumber STRING,
  Mobile STRING,
  BlackbayRouteId INT64,
  CourierGroup STRING,
  CFOwnershipModel STRING,
  Inactive INT64,
  ParcelConnectCFTerritory STRING
)
CLUSTER BY Inactive, RFCode, CourierGroup, CFOwnershipModel;
