DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_fl_ConSrv_Stg`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_fl_ConSrv_Stg`
(
  ConId INT64,
  CountryId INT64,
  ServiceItemId INT64,
  ProductId INT64,
  CreatedOn DATETIME,
  FMSInvoiceNo INT64,
  FMSInvoiceDate DATETIME,
  Price FLOAT64,
  Tax FLOAT64,
  Total FLOAT64,
  PickUpPrice FLOAT64,
  DeliveryPrice FLOAT64,
  DLBSBatchId INT64,
  DLBSInvoiceNo INT64,
  DLBSInvoiceDate DATETIME,
  DLBSPrice FLOAT64,
  DLBSTax FLOAT64,
  DLBSTotal FLOAT64,
  PLBSBatchId INT64,
  PLBSInvoiceNo INT64,
  PLBSInvoiceDate DATETIME,
  PLBSPrice FLOAT64,
  PLBSTax FLOAT64,
  PLBSTotal FLOAT64,
  ServicePrice FLOAT64,
  ServicePriceDiscountPercent FLOAT64,
  ServicePriceDiscountFixed FLOAT64,
  ServicePriceCommPercent FLOAT64,
  ServicePriceComm FLOAT64,
  UpdatedOn DATETIME
)
PARTITION BY DATE(CreatedOn)
CLUSTER BY ConId;
