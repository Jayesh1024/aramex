CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_DLS_CustomerLinks`
(
  CountryCode FLOAT64 NOT NULL,
  OESCustomerID FLOAT64 NOT NULL,
  Franchise STRING NOT NULL,
  CourierNo STRING,
  CustomerNo INT64,
  CustomerID INT64,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(ingestion_time);