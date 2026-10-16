DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_invhead`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_invhead`
(
  InvoiceNumber FLOAT64 NOT NULL,
  Date DATETIME,
  DeliveryFranchisee STRING NOT NULL,
  PickupFranchisee STRING,
  InvoiceTotalNOTUSED FLOAT64,
  InvoiceBatchID FLOAT64,
  Country INT64 NOT NULL,
  DeliveryRFCode STRING,
  PickupRFCode STRING,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(Date);