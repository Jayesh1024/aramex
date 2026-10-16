DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LSAT_InvoiceLine`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LSAT_InvoiceLine`
(
  InvoiceLine_HSK BYTES OPTIONS(description="Primary surrogate hash key for unique identification of the invoice line item."),
  Invoice_HSK BYTES OPTIONS(description="Foreign key hash linking to the master invoice header record."),
  FranchiseeCode_HSK BYTES OPTIONS(description="Foreign key hash linking to the franchise depot dimension."),
  Courier_HSK BYTES OPTIONS(description="Foreign key hash linking to the courier/driver dimension."),
  Customer_HSK BYTES OPTIONS(description="Foreign key hash linking to the customer account dimension."),
  Product_HSK BYTES OPTIONS(description="Foreign key hash linking to the product catalog dimension."),
  InvoiceNumber INT64 OPTIONS(description="Natural business identifier for the parent invoice document."),
  FranchiseeCode STRING OPTIONS(description="Natural business code for the regional franchise issuing the invoice."),
  CourierNumber STRING OPTIONS(description="Identifier of the courier driver linked to this specific line item's revenue."),
  CustomerKey STRING OPTIONS(description="Natural identifier or account code for the billed customer."),
  ProductCode STRING OPTIONS(description="Commercial code or abbreviation for the shipping product or service billed on this line."),
  Country STRING OPTIONS(description="Full country name corresponding to the transaction."),
  EnteredDate DATETIME OPTIONS(description="Calendar date and time when this line item was manually or systemically entered."),
  SystemDate DATETIME OPTIONS(description="Timestamp when the record was finalized into the financial system ledger."),
  InvoiceDateInvLine DATETIME OPTIONS(description="The official posting or generation date of the parent invoice."),
  Qty INT64 OPTIONS(description="Number of units, labels, or items billed on this specific line."),
  Price FLOAT64 OPTIONS(description="Total net monetary charge for this line item (Unit Price * Qty)."),
  Commission FLOAT64 OPTIONS(description="Monetary value of the commission allocated to the franchise or courier for this line."),
  PayCommission INT64 OPTIONS(description="Flag (1=Yes, 0=No) indicating whether commission is payable on this specific line item."),
  SaleType STRING OPTIONS(description="Classification of the revenue stream (e.g., Prepaid Label, Freight, Surcharge)."),
  PriceDiscounted INT64 OPTIONS(description="Flag (1=Discount Applied, 0=Standard Price) indicating if a discount was applied to the base rate."),
  GSTAmount FLOAT64 OPTIONS(description="The calculated tax amount specifically applied to this line item."),
  LineType STRING OPTIONS(description="Categorization of the line item record (e.g., Standard Item, Adjustment, Credit)."),
  Loaded DATETIME OPTIONS(description="Timestamp when the record was loaded into the target data warehouse pipeline."),
  ProcessId INT64 OPTIONS(description="Background ETL or batch process execution ID."),
  RecordSource STRING OPTIONS(description="Source application or database module name that created the record."),
  RecordSourceId INT64 OPTIONS(description="Primary key reference from the upstream billing line item table.")
)
PARTITION BY DATETIME_TRUNC(InvoiceDateInvLine, MONTH)
CLUSTER BY Country, InvoiceNumber, CustomerKey;
