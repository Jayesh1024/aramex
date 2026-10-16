DROP TABLE IF EXISTS `${PROJECT_ID}.${GOKU_SILVER_DATASET_ID}.OnlineEnquiries_NEW_dbo_tblFastLabel_Book_Detail`;
CREATE TABLE `${PROJECT_ID}.${GOKU_SILVER_DATASET_ID}.OnlineEnquiries_NEW_dbo_tblFastLabel_Book_Detail`
(
  LabelID INT64 NOT NULL,
  BookID INT64,
  LabelNumber STRING,
  CreateDate DATETIME,
  CountryCode INT64,
  ClientID STRING,
  CustomerID INT64,
  DateConsumed DATETIME,
  ConsumedByCustomerUserID INT64,
  AppliedToItemID INT64,
  LabelPrinted DATETIME,
  LabelPrinted_CustomerUserID INT64,
  DoNotPrint INT64,
  ExportedToIFSTable BOOL,
  PrintPickupBarcode INT64,
  TempUsage DATETIME,
  LblColour STRING,
  LblPrice FLOAT64,
  LblPrice1 FLOAT64,
  LblPrice2 FLOAT64,
  LblPrice3 FLOAT64,
  LblPrice4 FLOAT64,
  LblPrice5 FLOAT64,
  LblBook_Approved BOOL,
  IsPriceOverridden BOOL,
  OrgLblPrice FLOAT64,
  OrgLblPrice1 FLOAT64,
  ingestion_time TIMESTAMP
)
PARTITION BY DATETIME_TRUNC(CreateDate, MONTH);