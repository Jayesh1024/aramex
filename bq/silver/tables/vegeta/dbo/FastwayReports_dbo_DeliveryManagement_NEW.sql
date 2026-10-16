DROP TABLE IF EXISTS `${PROJECT_ID}.${VEGETA_SILVER_DATASET_ID}.FastwayReports_dbo_DeliveryManagement_NEW`;
CREATE TABLE `${PROJECT_ID}.${VEGETA_SILVER_DATASET_ID}.FastwayReports_dbo_DeliveryManagement_NEW`
(
  id INT64 NOT NULL,
  CountryCode INT64 NOT NULL,
  LabelNo STRING NOT NULL,
  UPI STRING,
  LastScanID INT64,
  PickupScanID INT64,
  DeliveryScanID INT64,
  RecordCreateDate DATETIME NOT NULL,
  LastScanDate DATETIME,
  PickupScanDate DATETIME,
  DeliveryScanDate DATETIME,
  CageScanRecordID INT64,
  LastStatusCode STRING,
  LastFranchiseeCode STRING,
  LastCourierNo STRING,
  PickupStatusCode STRING,
  PickupFranchiseeCode STRING,
  PickupCourierNo STRING,
  DeliveryStatusCode STRING,
  DeliveryFranchiseeCode STRING,
  DeliveryCourierNo STRING,
  ingestion_time TIMESTAMP
)
DEFAULT COLLATE ''
CLUSTER BY CountryCode, LabelNo;