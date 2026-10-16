DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.working_Fastway_Labels`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.working_Fastway_Labels`
(
  LabelNo STRING,
  BatchId INT64,
  Franchise STRING,
  PickupDelivery STRING,
  Status STRING,
  CourierNo STRING,
  Date DATETIME,
  batchDate DATETIME NOT NULL,
  Time STRING NOT NULL,
  FromDate DATETIME,
  ToDate DATETIME,
  NumberOfInvoices FLOAT64 NOT NULL,
  IsOpen2 STRING,
  InvoiceNumber INT64,
  InvoiceFranchiseAccountNumber STRING,
  CountryCode INT64,
  RecordId INT64 NOT NULL,
  CourierDate DATETIME,
  FileNumber INT64,
  CourierTime STRING,
  ProductId INT64
);
