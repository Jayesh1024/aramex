DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_labels`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_labels`
(
  LabelNo STRING,
  Franchise STRING,
  PickupDelivery STRING,
  Status STRING,
  CourierNo STRING,
  Date DATETIME,
  InvoiceNumber INT64,
  InvoiceFranchiseAccountNumber STRING,
  CountryCode INT64,
  RecordId INT64 NOT NULL,
  CourierDate DATETIME,
  FileNumber INT64,
  BatchId INT64,
  CourierTime STRING,
  ProductId INT64,
  DriverPayPeriodId INT64,
  FMSCustomerId INT64,
  DayOfWeekPaid INT64,
  iLocate STRING,
  PacketActionMessageId INT64,
  Latitude NUMERIC,
  Longitude NUMERIC,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(Date);