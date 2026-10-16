DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_fl_InvoiceHeader_Stg`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_fl_InvoiceHeader_Stg`
(
  InvoiceHeaderId INT64,
  BatchId INT64,
  RF STRING,
  ParentRF STRING,
  CountryId INT64,
  CustomerId INT64,
  ParentCustomerId INT64,
  InvoiceNo INT64,
  InvoiceDate DATETIME,
  Price FLOAT64,
  Tax FLOAT64,
  Total FLOAT64,
  GroupPrice FLOAT64,
  GroupTax FLOAT64,
  GroupTotal FLOAT64,
  Released INT64,
  RFLegalEntity INT64,
  ParentRFLegalEntity INT64,
  CFLegalEntity INT64,
  Level STRING,
  BankProcess INT64,
  ParentInvoiceHeaderId INT64,
  CFOverride STRING,
  CFOverrideBasePriceCommPercent FLOAT64,
  CFOverrideExcessPriceCommPercent FLOAT64,
  SelectedUI INT64,
  EnterpriseFastlabelType INT64,
  DueDate DATETIME,
  CloseDate DATETIME,
  TotalPaid FLOAT64,
  CourierNumber STRING,
  GroupTaxExempt INT64
)
PARTITION BY DATE(InvoiceDate)
CLUSTER BY CountryId, CourierNumber, CustomerId, InvoiceNo;
