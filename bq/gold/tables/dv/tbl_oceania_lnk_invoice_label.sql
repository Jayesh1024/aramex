DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LNK_Invoice_Label`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LNK_Invoice_Label`
(
  Invoice_Label_HSK BYTES OPTIONS(description="Cryptographic hash key serving as the primary surrogate key for this unique bridge record."),
  Invoice_HSK BYTES OPTIONS(description="Foreign key hash linking to the Invoice Hub/Dimension table."),
  FranchiseeCode_HSK BYTES OPTIONS(description="Foreign key hash linking to the Franchise/Depot Dimension table."),
  LabelNo_HSK BYTES OPTIONS(description="Foreign key hash linking to the Label/Parcel Hub/Dimension table."),
  InvoiceNumber INT64 OPTIONS(description="Natural business identifier of the financial invoice."),
  FranchiseeCode STRING OPTIONS(description="Natural business code for the regional franchise depot."),
  LabelNo STRING OPTIONS(description="Natural physical tracking barcode number of the billed parcel."),
  Loaded DATETIME OPTIONS(description="Timestamp when this link record was loaded into the data warehouse."),
  ProcessId INT64 OPTIONS(description="Background ETL or batch process execution ID."),
  RecordSource STRING OPTIONS(description="Source application or database module that established this relationship."),
  RecordSourceId INT64 OPTIONS(description="Primary key reference from the upstream source system.")
)
PARTITION BY DATE(Loaded)
CLUSTER BY InvoiceNumber;
