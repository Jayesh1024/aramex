DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Fact_KPI_Delivery_Performance`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Fact_KPI_Delivery_Performance`
(
  CountryCode INT64 OPTIONS(description="Numeric country code indicating operating division context."),
  PickupRF STRING OPTIONS(description="Regional Franchisee code of the origin depot handling parcel pickup collection."),
  DeliveryRF STRING OPTIONS(description="Regional Franchisee code of the destination depot handling final delivery."),
  FromCf STRING OPTIONS(description="Courier Franchisee run short-code handling origin pickup execution."),
  ToCf STRING OPTIONS(description="Courier Franchisee run short-code handling final-mile delivery drop-off."),
  DeliveryDate DATE OPTIONS(description="Calendar operational date when parcel delivery was completed or scheduled."),
  Category STRING OPTIONS(description="Logistics service lane categorization (e.g., 'Local', 'Interbranch')."),
  NumofLabels INT64 OPTIONS(description="Total volume of unique freight tracking labels processed across the performance window."),
  OnTimePickup INT64 OPTIONS(description="Quantitative count or compliance percentage of parcels collected within SLA target."),
  OnTimeLEA INT64 OPTIONS(description="Quantitative count or compliance percentage of Linehaul Gateway Arrival/Departure (LEA) milestones met on time."),
  OnTimeDelivery INT64 OPTIONS(description="Quantitative count or compliance percentage of parcels delivered within baseline SLA window."),
  OnTimeSLA INT64 OPTIONS(description="Overall aggregated end-to-end Service Level Agreement compliance indicator.")
)
PARTITION BY DeliveryDate
CLUSTER BY CountryCode, Category, FromCf, ToCf;
