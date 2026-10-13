CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_fl_PriceListCustomerOverride`
(
  CountryId INT64 NOT NULL,
  CustomerId INT64 NOT NULL,
  PriceList STRING NOT NULL,
  ProductId INT64 NOT NULL,
  BaseDiscountPercent FLOAT64,
  ExcessDiscountPercent FLOAT64,
  BaseCommissionOverridePercent FLOAT64,
  BaseCommissionOverridePercentForce BOOL,
  ExcessCommissionOverridePercent FLOAT64,
  ExcessCommissionOverrideForce BOOL,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(ingestion_time);