DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_fl_PriceListCustomerOverride`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_fl_PriceListCustomerOverride`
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