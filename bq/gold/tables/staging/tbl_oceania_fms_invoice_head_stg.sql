DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_FMS_InvoiceHead_Stg`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_FMS_InvoiceHead_Stg`
(
  RFCode STRING,
  InvoiceNumber INT64,
  EnteredDate DATETIME,
  EnterTime INT64,
  CourierInvoiceBelongsTo STRING,
  CustomerId INT64,
  CourierIdCommisionPaidTo STRING,
  InvoiceTotalAmount FLOAT64,
  TaxAmount FLOAT64,
  AmountPaid FLOAT64,
  Balance FLOAT64,
  PaidOnEntry INT64,
  InsuranceAmount FLOAT64,
  DissectionLines INT64,
  CourierFloatIssuesGoTo STRING,
  FullyPaid INT64,
  Committed INT64,
  NMId INT64,
  InvoiceCopyDate DATETIME,
  BatchId INT64,
  SystemDate DATETIME,
  CreditedAmount FLOAT64,
  CreditedTax FLOAT64,
  PurchaseOrderNumber STRING,
  Comments STRING,
  ExcludedFromBaseRate INT64
)
PARTITION BY DATETIME_TRUNC(EnteredDate, MONTH)
CLUSTER BY NMId, CustomerId, InvoiceNumber;
