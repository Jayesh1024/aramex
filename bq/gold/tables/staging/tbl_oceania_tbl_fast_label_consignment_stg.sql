DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_tblFastLabel_Consignment_Stg`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_tblFastLabel_Consignment_Stg`
(
  LabelNumber STRING,
  CreateDate DATETIME,
  CountryCode INT64,
  ClientID STRING,
  CustomerID INT64,
  LabelPrinted DATETIME,
  ConsumedByCustomerUserID INT64,
  LblColour STRING,
  LblPrice FLOAT64,
  LblPrice1 FLOAT64,
  Reference STRING,
  Packaging STRING,
  Weight FLOAT64,
  WeightCubic FLOAT64,
  Length FLOAT64,
  Width FLOAT64,
  Height FLOAT64,
  ManifestID INT64,
  Address1 STRING,
  Address2 STRING,
  Town STRING,
  PostCode STRING,
  State STRING,
  destRF STRING,
  BookID INT64,
  DateConsumed DATETIME,
  ConsignmentID INT64
)
PARTITION BY DATE(CreateDate)
CLUSTER BY ConsignmentID, DateConsumed;
