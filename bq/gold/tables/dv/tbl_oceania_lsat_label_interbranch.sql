DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LSAT_Label_Interbranch`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LSAT_Label_Interbranch`
(
  Label_InterBranch_HSK BYTES OPTIONS(description="Cryptographic hash key generated for unique inter-branch settlement record identification."),
  LabelNo STRING OPTIONS(description="Natural physical tracking barcode number representing the parcel being settled."),
  CountryCode STRING OPTIONS(description="International country code associated with the inter-branch transaction."),
  InvoiceNumber INT64 OPTIONS(description="Internal invoice identifier generated for the settlement between the two route facilities."),
  InvoiceDate DATETIME OPTIONS(description="Date and time when the inter-branch invoice was issued."),
  InvoiceFromRF STRING OPTIONS(description="Route facility code issuing the invoice (the depot owed money for services rendered)."),
  InvoiceToRF STRING OPTIONS(description="Route facility code receiving the invoice (the depot paying for the service)."),
  ProductID INT64 OPTIONS(description="Foreign key identifier for the shipping product or service tier being billed."),
  Category STRING OPTIONS(description="Operational or accounting category for the inter-branch charge."),
  DeliveryDate DATE OPTIONS(description="The calendar date the parcel was successfully delivered by the destination facility."),
  DeliveryTime STRING OPTIONS(description="The time of day the parcel was successfully delivered."),
  Price FLOAT64 OPTIONS(description="Internal transfer price or financial settlement amount charged between the branches."),
  Loaded DATETIME OPTIONS(description="Timestamp when the record was loaded into the target data warehouse pipeline."),
  ProcessId INT64 OPTIONS(description="Background ETL or batch process execution ID."),
  RecordSource STRING OPTIONS(description="Source database module or application name generating the settlement."),
  BatchId INT64 OPTIONS(description="Identifier grouping this settlement transaction into a specific financial batch run.")
)
PARTITION BY DATETIME_TRUNC(InvoiceDate, MONTH)
CLUSTER BY CountryCode, Category, LabelNo;
