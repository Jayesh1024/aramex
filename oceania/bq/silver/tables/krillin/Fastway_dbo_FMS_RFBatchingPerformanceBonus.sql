CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_FMS_RFBatchingPerformanceBonus`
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