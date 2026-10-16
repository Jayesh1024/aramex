DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LNK_Product_ServiceCon`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LNK_Product_ServiceCon`
(
  Product_ServiceCon_HSK BYTES OPTIONS(description="Cryptographic hash key serving as the primary surrogate key for the consignment-service record."),
  Product_HSK BYTES OPTIONS(description="Foreign key hash linking to the product master dimension."),
  ConId INT64 OPTIONS(description="Foreign key identifier linking to the master consignment (shipment) record."),
  Country STRING OPTIONS(description="The country or geographic market where this service was provisioned."),
  ProductCode STRING OPTIONS(description="Commercial code or abbreviation representing the primary shipping product."),
  ServiceItem STRING OPTIONS(description="Name or description of the service item."),
  ServiceItemId INT64 OPTIONS(description="Unique identifier for the service item."),
  Loaded DATETIME OPTIONS(description="Timestamp when the record was loaded into the target data warehouse pipeline."),
  ProcessId INT64 OPTIONS(description="Background ETL or batch process execution ID."),
  RecordSource STRING OPTIONS(description="Source application or database module name that created the record."),
  RecordSourceId INT64 OPTIONS(description="Primary key reference from the upstream source system.")
)
PARTITION BY DATE(Loaded)
CLUSTER BY ServiceItemId;
