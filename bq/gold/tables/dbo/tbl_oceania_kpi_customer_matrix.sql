DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_KPICustomerMatrix`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_KPICustomerMatrix`
(
  `Pickup RF` STRING OPTIONS(description="Origin Regional Franchisee (RF) depot short-code."),
  `Delivery RF` STRING OPTIONS(description="Destination Regional Franchisee (RF) depot short-code."),
  Days STRING OPTIONS(description="Target transit baseline duration (in net business days) between origin and destination."),
  IsCurrent INT64 OPTIONS(description="Boolean flag indicating whether the lane SLA rule configuration is active."),
  ValidFrom DATETIME OPTIONS(description="Effective calendar start timestamp for this customer matrix rule."),
  ValidTo DATETIME OPTIONS(description="Effective calendar expiry timestamp for this customer matrix rule.")
)
PARTITION BY DATETIME_TRUNC(ValidFrom, MONTH)
CLUSTER BY Days, IsCurrent;
