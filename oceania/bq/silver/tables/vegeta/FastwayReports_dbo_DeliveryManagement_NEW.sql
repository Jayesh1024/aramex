CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_vegeta_silver.FastwayReports_dbo_DeliveryManagement_NEW`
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