DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_FMS_RFBatchingPerformanceBonus`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_FMS_RFBatchingPerformanceBonus`
(
  CountryCode INT64 NOT NULL,
  DateBOM DATETIME NOT NULL,
  DeliveryRF STRING NOT NULL,
  PickupRF STRING NOT NULL,
  PerformancePercentage FLOAT64,
  FMSInvoiceBatchId INT64,
  FMSInvoiceNumber INT64,
  DLBSAmount FLOAT64,
  DLBSPercentageToApply FLOAT64,
  DLBSBonus FLOAT64,
  MYFDLBSAmount FLOAT64,
  MYFastwayLowerWeightAmount FLOAT64,
  MYFastwayLowerPercentageToApply FLOAT64,
  MYFastwayLowerWeightBonus FLOAT64,
  MYFastwayUpperWeightAmount FLOAT64,
  MYFastwayUpperPercentageToApply FLOAT64,
  MYFastwayUpperWeightBonus FLOAT64,
  CreatedDate DATETIME,
  CreatedBy STRING,
  UpdatedDate DATETIME,
  UpdatedBY STRING,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(DateBOM);