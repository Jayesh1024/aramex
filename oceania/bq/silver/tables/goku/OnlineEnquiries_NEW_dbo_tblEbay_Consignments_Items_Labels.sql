CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_goku_silver.OnlineEnquiries_NEW_dbo_tblEbay_Consignments_Items_Labels`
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