DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_KPIScanGroups`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_KPIScanGroups`
(
  CountryCode INT64 OPTIONS(description="Standardized numeric country identifier key."),
  KPIGroup STRING OPTIONS(description="Primary operational classification grouping for Service Level Agreement KPI scan milestones."),
  ScanStatus STRING OPTIONS(description="Specific operational barcode scan status code mapped to this KPI group.")
)
CLUSTER BY ScanStatus, CountryCode, KPIGroup;
