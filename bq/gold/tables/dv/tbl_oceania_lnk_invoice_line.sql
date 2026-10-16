DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LNK_InvoiceLine`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LNK_InvoiceLine`
(
  InvoiceLine_HSK BYTES OPTIONS(description="Hashed surrogate key uniquely identifying the invoice line item relationship."),
  Invoice_HSK BYTES OPTIONS(description="Hashed surrogate key representing the parent invoice header record."),
  FranchiseeCode_HSK BYTES OPTIONS(description="Hashed surrogate key representing the Regional Franchisee depot code."),
  Courier_HSK BYTES OPTIONS(description="Hashed surrogate key representing the Courier Franchisee driver run."),
  Customer_HSK BYTES OPTIONS(description="Hashed surrogate key representing the customer account."),
  Product_HSK BYTES OPTIONS(description="Hashed surrogate key representing the freight product or service tier."),
  InvoiceNumber INT64 OPTIONS(description="Unique financial tax invoice reference number."),
  FranchiseeCode STRING OPTIONS(description="Regional Franchisee (RF) depot terminal short-code identifier (e.g., ADL)."),
  CourierNumber STRING OPTIONS(description="Courier Franchisee run or driver route identifier number."),
  CustomerKey STRING OPTIONS(description="Primary business key identifying the customer account (e.g., ADL0010013)."),
  ProductCode STRING OPTIONS(description="Unique product service tariff classification code (e.g., BD, QI)."),
  Country STRING OPTIONS(description="Official localized country name context (e.g., Australia, New Zealand)."),
  Loaded DATETIME OPTIONS(description="System timestamp recording when the link record was ingested into the data warehouse."),
  ProcessId INT64 OPTIONS(description="Background ETL or batch execution process job identifier."),
  RecordSource STRING OPTIONS(description="Primary source database table or system name originating the invoice line record."),
  RecordSourceId INT64 OPTIONS(description="Primary surrogate key or record identifier in the originating source system table.")
)
PARTITION BY DATE(Loaded)
CLUSTER BY InvoiceNumber, Country;
