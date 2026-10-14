CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.Staging_FMS_InvoiceLines_Stg`
(
  RFId STRING,
  InvoiceNumber INT64,
  ProductId INT64,
  Qty INT64,
  Price FLOAT64,
  Commission FLOAT64,
  PayCommission INT64,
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
  PriceDiscounted INT64,
  GSTAmount FLOAT64,
  NMId INT64,
  BatchId INT64,
  SystemDate DATETIME,
  CreditedQty INT64,
  CreditedPrice FLOAT64,
  CreditedTax FLOAT64,
  LineType STRING,
  BatchingProgram STRING,
  BatchingArguments STRING
)
PARTITION BY DATETIME_TRUNC(InvoiceDateInvLine, MONTH)
CLUSTER BY InvoiceNumber, RFId, NMId;
