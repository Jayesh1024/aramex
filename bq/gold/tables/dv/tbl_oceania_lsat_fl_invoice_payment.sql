DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LSAT_FL_InvoicePayment`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LSAT_FL_InvoicePayment`
(
  InvoicePaymentId INT64 OPTIONS(description="Primary key for this specific payment application record."),
  CountryId INT64 OPTIONS(description="Numeric international country identifier for the payment entity."),
  CustomerId INT64 OPTIONS(description="Foreign key identifying the customer account that made the payment."),
  InvoiceHeaderId INT64 OPTIONS(description="Foreign key linking this payment to the specific customer invoice being paid down."),
  JournalId INT64 OPTIONS(description="Foreign key connecting this payment to a specific batch or entry in the general accounting ledger."),
  Amount FLOAT64 OPTIONS(description="The actual monetary value applied to the invoice during this transaction."),
  UpdatedOn DATETIME OPTIONS(description="Date and time when this payment record was last created or updated."),
  UpdatedBy STRING OPTIONS(description="System username or ID of the person (or system process) who last modified the record."),
  Loaded DATETIME OPTIONS(description="Timestamp when the record was loaded into the target data warehouse."),
  ProcessId INT64 OPTIONS(description="Background ETL or batch process execution ID."),
  RecordSource STRING OPTIONS(description="Source application or database module name that created the payment record.")
)
PARTITION BY DATETIME_TRUNC(UpdatedOn, MONTH)
CLUSTER BY InvoicePaymentId, CustomerId;
