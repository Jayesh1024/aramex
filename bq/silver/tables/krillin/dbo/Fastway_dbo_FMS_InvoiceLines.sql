DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_FMS_InvoiceLines`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_FMS_InvoiceLines`
(
  RFId STRING NOT NULL,
  InvoiceNumber INT64 NOT NULL,
  ProductId INT64 NOT NULL,
  Qty INT64,
  Price FLOAT64,
  Commission FLOAT64,
  PayCommission BOOL,
  DontPayCommissionReason STRING,
  RecieptLabelsScanned INT64,
  ReceiptLabelssUnknown INT64,
  IssueTotalLabelsScanned INT64,
  IssuesLabelsOwedAtEntry INT64,
  IssueOwedOnThisInvoice INT64,
  QtyToIssue INT64,
  SaleType STRING,
  InvoiceDateInvLine DATETIME,
  InvoiceDateTime STRING,
  PriceDiscounted BOOL,
  GSTAmount FLOAT64,
  NMId INT64,
  BatchId INT64,
  SystemDate DATETIME,
  CreditedQty INT64,
  CreditedPrice FLOAT64,
  CreditedTax FLOAT64,
  LineType STRING NOT NULL,
  BatchingProgram STRING,
  BatchingArguments STRING,
  ingestion_time TIMESTAMP
)
PARTITION BY DATETIME_TRUNC(InvoiceDateInvLine, MONTH);