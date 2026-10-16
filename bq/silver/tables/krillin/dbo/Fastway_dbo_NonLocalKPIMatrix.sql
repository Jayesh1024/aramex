DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_NonLocalKPIMatrix`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_NonLocalKPIMatrix`
(
  CountryCode INT64 NOT NULL,
  PickupFranchise STRING NOT NULL,
  DeliveryFranchise STRING NOT NULL,
  Prefix STRING NOT NULL,
  Days INT64,
  GroupId FLOAT64 NOT NULL,
  EconomyDays INT64,
  PriorityDays INT64,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(ingestion_time);