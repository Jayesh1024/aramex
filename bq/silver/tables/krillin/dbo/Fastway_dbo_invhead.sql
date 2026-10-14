CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_invhead`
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