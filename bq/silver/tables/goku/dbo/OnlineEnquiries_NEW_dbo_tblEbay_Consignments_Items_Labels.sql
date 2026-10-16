DROP TABLE IF EXISTS `${PROJECT_ID}.${GOKU_SILVER_DATASET_ID}.OnlineEnquiries_NEW_dbo_tblEbay_Consignments_Items_Labels`;
CREATE TABLE `${PROJECT_ID}.${GOKU_SILVER_DATASET_ID}.OnlineEnquiries_NEW_dbo_tblEbay_Consignments_Items_Labels`
(
  ID INT64 NOT NULL,
  EbayConsignmentItemID INT64,
  CreatedDateUTC DATETIME,
  LabelCost FLOAT64,
  LabelNumber STRING,
  PackageType INT64,
  Prefix STRING,
  LabelColour STRING,
  Status INT64,
  AdminStatus INT64,
  CommissionPercentage FLOAT64,
  PickUpScan DATETIME,
  CageScan DATETIME,
  DeliveryScan DATETIME,
  DeliveryOnBoardScan DATETIME,
  IsTransferredToPickupDash INT64,
  ingestion_time TIMESTAMP
)
PARTITION BY DATETIME_TRUNC(CreatedDateUTC, MONTH);