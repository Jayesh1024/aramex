CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_KPIImpactCodes`
(
  CountryCode INT64,
  ScanStatus STRING,
  CF STRING,
  RF STRING,
  Mile STRING,
  DateStart DATETIME,
  DateEnd DATETIME
)
PARTITION BY DATE(DateStart)
CLUSTER BY CountryCode, ScanStatus, RF, CF;
