DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_fl_PriceLists`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_fl_PriceLists`
(
  CountryId INT64,
  RFCode STRING NOT NULL,
  PriceListCode STRING NOT NULL,
  Description STRING,
  WeightPriceTypeId INT64,
  PricingLocked BOOL,
  MinTopUp FLOAT64,
  Deleted BOOL,
  MinimumParcelsInPeriod INT64,
  MaximumParcelsInPeriod INT64,
  UpdatedOn DATETIME,
  UpdatedBy STRING,
  DomOrInt STRING,
  CarrierId INT64,
  ProfileId INT64,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(UpdatedOn);