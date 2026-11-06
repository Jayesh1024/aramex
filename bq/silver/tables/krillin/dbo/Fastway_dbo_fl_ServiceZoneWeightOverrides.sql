DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_fl_ServiceZoneWeightOverrides`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_fl_ServiceZoneWeightOverrides`
(
  OverrideId INT64 NOT NULL,
  ServiceItemId INT64 NOT NULL,
  Zone STRING NOT NULL,
  FromWeight FLOAT64 NOT NULL,
  ToWeight FLOAT64,
  PickupAmount FLOAT64,
  ServiceCommission FLOAT64,
  ServiceAmount FLOAT64,
  FixedOrPercentage STRING,
  UpdatedOn DATETIME,
  UpdatedBy STRING,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(UpdatedOn);