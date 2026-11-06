DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_KPIExcludedLabels`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_KPIExcludedLabels`
(
  CountryCode INT64 OPTIONS(description="Standardized numeric country identifier key."),
  CountryName STRING OPTIONS(description="Official localized name of the country entity."),
  LabelPrefix STRING OPTIONS(description="Bar-code or tracking label prefix string designated for exclusion from SLA KPI calculations.")
)
CLUSTER BY CountryCode, LabelPrefix;
