DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_ConsignmentItem_Stg`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_ConsignmentItem_Stg`
(
  LabelNumber STRING,
  CountryId INT64,
  WebCustomerId INT64,
  CustomerID INT64,
  ReceiverCompanyName STRING,
  ReceiverContactName STRING,
  ReceiverAddress1 STRING,
  ReceiverAddress2 STRING,
  ReceiverSuburb STRING,
  ReceiverCity STRING,
  ReceiverPostcode STRING,
  ReceiverPhone STRING,
  ReceiverEmail STRING,
  PrintedOn DATETIME,
  Reference STRING,
  SpecialInstructions STRING,
  DestinationRF STRING,
  ManifestId INT64,
  Price FLOAT64,
  InvoiceNo STRING,
  ItemCount INT64,
  CreatedOn DATETIME,
  WeightDead FLOAT64,
  WeightCubic FLOAT64,
  Length FLOAT64,
  Width FLOAT64,
  Height FLOAT64,
  Colour STRING,
  ConsignmentItemId INT64
)
PARTITION BY DATE(PrintedOn)
CLUSTER BY CountryId, CustomerID, ConsignmentItemId;
