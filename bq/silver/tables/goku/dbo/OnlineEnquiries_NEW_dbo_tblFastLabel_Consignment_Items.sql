DROP TABLE IF EXISTS `${PROJECT_ID}.${GOKU_SILVER_DATASET_ID}.OnlineEnquiries_NEW_dbo_tblFastLabel_Consignment_Items`;
CREATE TABLE `${PROJECT_ID}.${GOKU_SILVER_DATASET_ID}.OnlineEnquiries_NEW_dbo_tblFastLabel_Consignment_Items`
(
  ItemID INT64 NOT NULL,
  ConsignmentID INT64,
  CountryCreateDate DATETIME,
  Reference STRING,
  Packaging STRING,
  Weight FLOAT64,
  WeightCubic FLOAT64,
  Length FLOAT64,
  Width FLOAT64,
  Height FLOAT64,
  seqNumber INT64,
  DatePrinted DATETIME,
  PrintedByCustomerUserID INT64,
  ad_Excess INT64,
  Price_Cost FLOAT64,
  Price_Other FLOAT64,
  Price_OtherTypeID INT64,
  FailedReason STRING,
  packedInCustomID INT64,
  Pscanned BOOL,
  PrePrintedReturnId INT64,
  IsPreprintedReturnConsignment BOOL,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(CountryCreateDate);