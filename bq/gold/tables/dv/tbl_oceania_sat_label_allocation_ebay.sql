DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Label_Allocation_EBAY`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Label_Allocation_EBAY`
(
  LabelNo_HSK BYTES OPTIONS(description="SHA-1 cryptographic hash generated from the primary barcode for indexing."),
  LabelNo STRING OPTIONS(description="Natural physical tracking barcode number printed on or assigned to the item."),
  CountryCode INT64 OPTIONS(description="Numeric international country identifier for the label transaction."),
  Country STRING OPTIONS(description="Full country name corresponding to the location."),
  CreateDateUTC DATETIME OPTIONS(description="Timestamp in UTC when the label movement record was initially created."),
  OriginRF STRING OPTIONS(description="Code representing the originating route facility issuing or shipping the label stock."),
  DestinationRF STRING OPTIONS(description="Code representing the target route facility receiving or managing the label stock."),
  LabelColour STRING OPTIONS(description="Color classification representing pre-printed label zones or product tiers."),
  LabelCost FLOAT64 OPTIONS(description="Cost or unit value of the physical label stock item."),
  Loaded DATETIME OPTIONS(description="UTC timestamp indicating when the label was scanned onto a transfer manifest/container."),
  ProcessId INT64 OPTIONS(description="Background ETL or batch process execution ID."),
  RecordSource STRING OPTIONS(description="Source system name or module that generated the label movement event."),
  RecordSourceId INT64 OPTIONS(description="Primary key reference from the upstream origin system record."),
  ValidFrom DATETIME OPTIONS(description="Temporal timestamp indicating when this label movement version became active."),
  ValidTo DATETIME OPTIONS(description="Temporal timestamp indicating when this label movement version expired."),
  IsCurrent INT64 OPTIONS(description="Flag (1=Active/Current, 0=Historical) denoting the active version of the record.")
)
PARTITION BY DATETIME_TRUNC(CreateDateUTC, MONTH)
CLUSTER BY CountryCode, IsCurrent, LabelNo;
