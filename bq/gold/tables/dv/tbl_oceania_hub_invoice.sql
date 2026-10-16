DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_HUB_Invoice`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_HUB_Invoice`
(
  Invoice_HSK BYTES OPTIONS(description="Cryptographic hash key serving as the primary surrogate key for a unique invoice entity."),
  InvoiceNumber INT64 OPTIONS(description="Natural business identifier / sequential number assigned to the financial invoice."),
  FranchiseeCode STRING OPTIONS(description="Natural business code for the regional franchise depot that issued the invoice."),
  CourierNumber STRING OPTIONS(description="Identifier of the courier driver linked to this invoice's revenue generation."),
  Country STRING OPTIONS(description="The country where the invoice was issued."),
  Loaded DATETIME OPTIONS(description="Timestamp when the invoice reference record was loaded into the target data warehouse pipeline."),
  ProcessId INT64 OPTIONS(description="Background ETL or batch process execution ID."),
  RecordSource STRING OPTIONS(description="Source application or database module name that registered the distinct invoice.")
)
PARTITION BY DATE(Loaded)
CLUSTER BY CourierNumber, FranchiseeCode, InvoiceNumber;
