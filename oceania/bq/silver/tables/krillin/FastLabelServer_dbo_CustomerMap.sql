CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.FastLabelServer_dbo_CustomerMap`
(
  CountryId INT64 NOT NULL,
  CustomerId INT64 NOT NULL,
  WebCustomerId INT64 NOT NULL,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(ingestion_time);