DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_DLBSRFBatching`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_DLBSRFBatching`
(
  BatchId INT64 OPTIONS(description="Primary unique numeric identifier assigned to the delivery label billing system batch run."),
  Date DATETIME OPTIONS(description="Operational calendar date when the batch billing run was created."),
  Time STRING OPTIONS(description="Elapsed time offset or seconds timestamp tracking when batch processing commenced."),
  FromDate DATETIME OPTIONS(description="Calendar start date of the operational period covered by this billing batch."),
  ToDate DATETIME OPTIONS(description="Calendar end date of the operational period covered by this billing batch."),
  NumberOfInvoices INT64 OPTIONS(description="Total quantitative count of individual RF invoices compiled within this batch run."),
  CountryCode INT64 OPTIONS(description="Standardized numeric country identifier key."),
  Processing STRING OPTIONS(description="Operational execution status flag (e.g., 'N' for completed, 'Y' for active)."),
  Info STRING OPTIONS(description="Reference tracking label number or operational metadata summary for the batch."),
  Released STRING OPTIONS(description="Boolean status indicator defining whether the batch statements have been released."),
  IsOpen STRING OPTIONS(description="Operational batch status indicator ('F' for finalized/closed, 'T' for open)."),
  LastExceptionNo INT64 OPTIONS(description="Audit sequence counter tracking the last processed error or exception log number."),
  PricedAndPrinted STRING OPTIONS(description="Boolean status indicator confirming whether financial pricing and invoice printing are complete.")
)
PARTITION BY DATETIME_TRUNC(Date, MONTH)
CLUSTER BY CountryCode;
