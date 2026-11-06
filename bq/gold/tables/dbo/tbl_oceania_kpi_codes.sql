DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_KPICodes`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_KPICodes`
(
  CountryCode INT64 OPTIONS(description="Standardized numeric country code context."),
  KPIGroup STRING OPTIONS(description="Primary operational classification grouping for Service Level Agreement KPI milestones."),
  SubGroup STRING OPTIONS(description="Categorical sub-grouping or tiered category code for KPI tracking."),
  ScanStatus STRING OPTIONS(description="Specific operational barcode scan status code associated with the KPI threshold.")
)
CLUSTER BY CountryCode, KPIGroup, ScanStatus;
