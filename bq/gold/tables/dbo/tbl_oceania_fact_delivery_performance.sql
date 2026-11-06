DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Fact_Delivery_Performance`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Fact_Delivery_Performance`
(
  ReceivedRF STRING OPTIONS(description="Regional Franchisee (RF) depot short-code where the freight parcel was initially received."),
  DeliveryRF STRING OPTIONS(description="Destination Regional Franchisee (RF) depot short-code handling final delivery."),
  DeliveryCF STRING OPTIONS(description="Courier Franchisee (CF) run short-code handling final-mile delivery drop-off."),
  DeliveryDate DATE OPTIONS(description="Calendar operational date when parcel delivery was executed or scheduled."),
  Category STRING OPTIONS(description="Operational logistics service lane categorization (e.g., 'Interbranch', 'Local')."),
  NumLabels INT64 OPTIONS(description="Total quantitative count of unique freight tracking labels processed across the performance window."),
  OnTimeKPI INT64 OPTIONS(description="Quantitative count or volume of parcel deliveries meeting the baseline primary KPI threshold."),
  OnTimeKPI1 INT64 OPTIONS(description="Quantitative count or volume of parcel deliveries meeting the secondary tier-1 KPI target threshold."),
  OnTimeKPI2 INT64 OPTIONS(description="Quantitative count or volume of parcel deliveries meeting the secondary tier-2 KPI target threshold."),
  OnTimeSLA INT64 OPTIONS(description="Quantitative count or volume of parcel deliveries fully compliant with contractual Service Level Agreement (SLA) targets."),
  ProcessId INT64 OPTIONS(description="Background ETL or batch processing job execution identifier."),
  Created DATETIME OPTIONS(description="System timestamp recording when the performance summary record was first generated."),
  Updated DATETIME OPTIONS(description="System timestamp recording when the performance summary record was last modified.")
)
PARTITION BY DeliveryDate
CLUSTER BY ReceivedRF, DeliveryRF, DeliveryCF, Category;
