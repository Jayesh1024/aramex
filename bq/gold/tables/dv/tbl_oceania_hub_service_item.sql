DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_HUB_ServiceItem`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_HUB_ServiceItem`
(
  ServiceItem_HSK BYTES OPTIONS(description="Cryptographic hash key serving as the primary surrogate key for a unique service item/add-on."),
  Country STRING OPTIONS(description="The country or geographic market where this add-on service is offered."),
  ServiceItem STRING OPTIONS(description="Name of the service applied to a shipment."),
  Loaded DATETIME OPTIONS(description="Timestamp when the reference record was loaded into the target data warehouse pipeline."),
  ProcessId INT64 OPTIONS(description="Background ETL or batch process execution ID."),
  RecordSource STRING OPTIONS(description="Source application or database module managing the service catalog."),
  RecordSourceId INT64 OPTIONS(description="Primary key reference or internal identifier from the upstream source system.")
)
PARTITION BY DATE(Loaded);
