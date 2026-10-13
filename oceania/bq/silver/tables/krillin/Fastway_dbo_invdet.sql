CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_invdet`
(
  CountryCode INT64 NOT NULL,
  DeliveryFranchisee STRING NOT NULL,
  InvoiceNumber FLOAT64 NOT NULL,
  ProductCode STRING NOT NULL,
  NumberOfDeliverys FLOAT64,
  DeliveryCostPerProduct FLOAT64,
  Prefix STRING,
  DeliveryRFCode STRING,
  NoPMatch FLOAT64,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(ingestion_time);