DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_AmazonInternationalSLA`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_AmazonInternationalSLA`
(
  `From` STRING,
  Suburb STRING OPTIONS(description="The clear human-readable geographic locality or suburb name where the final delivery address is situated (e.g., 'KINGS CROSS', 'WATERLOO'). Mapped by the system to dictate destination courier splits."),
  Postcode INT64 OPTIONS(description="The standardized 4-digit regulatory numeric postal code mapping to the target delivery locality (e.g., 2011, 2220). Acts as a foundational routing and delivery lane identifier key."),
  Depot_Code STRING OPTIONS(description="The internal numeric or alphanumeric structural code mapping directly to the localized sorting franchise or physical hub responsible for handling the freight inside that sector."),
  Transit_speed INT64 OPTIONS(description="An operational target parameter or benchmark velocity metric (typically expressed in net hours or days) that defines the contractual transit threshold window assigned to that specific logistics lane under the international service tier agreement.")
)
CLUSTER BY Suburb, Postcode, Depot_Code;
