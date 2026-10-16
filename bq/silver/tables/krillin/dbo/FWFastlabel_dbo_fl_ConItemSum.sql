DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.FWFastlabel_dbo_fl_ConItemSum`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.FWFastlabel_dbo_fl_ConItemSum`
(
  ConId INT64 NOT NULL,
  LineNo INT64 NOT NULL,
  Quantity INT64,
  PackageTypeId INT64,
  ProductId INT64,
  SatchelSize STRING,
  CustomPackageTypeId INT64,
  WeightPriceTypeId INT64,
  WeightDead FLOAT64,
  WeightCubic FLOAT64,
  WeightPriced FLOAT64,
  Length FLOAT64,
  Width FLOAT64,
  Height FLOAT64,
  Reference STRING,
  Price FLOAT64,
  Tax FLOAT64,
  Total FLOAT64,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(ingestion_time);