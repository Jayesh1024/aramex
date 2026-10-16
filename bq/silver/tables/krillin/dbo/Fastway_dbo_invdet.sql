DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_invdet`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_invdet`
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