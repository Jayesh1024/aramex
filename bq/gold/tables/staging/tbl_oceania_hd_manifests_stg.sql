DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_HDManifests_Stg`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_HDManifests_Stg`
(
  ManifestId INT64,
  ConDate STRING,
  LabelNo STRING,
  SendAdd1 STRING,
  SendAdd2 STRING,
  SendAdd3 STRING,
  SendAdd4 STRING,
  SendAdd5 STRING,
  SendAdd6 STRING,
  RecAdd1 STRING,
  RecAdd2 STRING,
  RecAdd3 STRING,
  RecAdd4 STRING,
  RecAdd5 STRING,
  RecAdd6 STRING,
  ClientId STRING,
  CollectionPostCode STRING,
  CollectionCountryCode INT64,
  DeliveryPostCode STRING,
  DeliveryCountryCode INT64,
  CustomerID INT64,
  DeliveryRF STRING,
  CollectionRF STRING,
  CountryCode INT64,
  Quantity INT64,
  Weight FLOAT64,
  Width FLOAT64,
  Length FLOAT64,
  Height FLOAT64,
  DateInserted DATETIME,
  RecordId INT64,
  UniqueParcelIdentifier STRING
)
PARTITION BY DATE(DateInserted)
CLUSTER BY CountryCode, RecordId, CustomerID, LabelNo;
