DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_LocalKPIMatrix`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_LocalKPIMatrix`
(
  CountryCode INT64 OPTIONS(description="Standardized numeric country identifier key."),
  Franchise STRING OPTIONS(description="Regional Franchisee (RF) depot terminal code handling localized delivery."),
  Prefix STRING OPTIONS(description="Target barcode or tracking label prefix string."),
  StartTime STRING OPTIONS(description="Scheduled operational start timestamp/time for the localized delivery window."),
  EndTIme STRING OPTIONS(description="Scheduled operational end timestamp/time for the localized delivery window."),
  Cycle INT64 OPTIONS(description="Delivery wave or sorting cycle number (e.g., 1 for AM wave, 2 for PM wave)."),
  GroupId FLOAT64 OPTIONS(description="KPI group identifier mapping to specific localized route configurations.")
)
CLUSTER BY CountryCode, Franchise, Prefix;
