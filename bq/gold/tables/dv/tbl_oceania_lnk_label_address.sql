DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LNK_Label_Address`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LNK_Label_Address`
(
  LabelNo_HSK BYTES OPTIONS(description="Cryptographic hash key generated from the label barcode, serving as the primary surrogate key."),
  Pickup_Address_HSK BYTES OPTIONS(description="Foreign key hash linking the label to its origin/collection address in the Address Dimension."),
  Delivery_Address_HSK BYTES OPTIONS(description="Foreign key hash linking the label to its target destination address in the Address Dimension."),
  LabelNo STRING OPTIONS(description="Natural physical tracking barcode number representing the parcel."),
  Loaded DATETIME OPTIONS(description="Timestamp when the record was loaded into the target data warehouse pipeline."),
  ProcessId INT64 OPTIONS(description="Background ETL or batch process execution ID."),
  RecordSource STRING OPTIONS(description="Source application or database module name that created the routing record."),
  RecordSourceId INT64 OPTIONS(description="Primary key reference from the upstream source system.")
)
PARTITION BY DATE(Loaded)
CLUSTER BY LabelNo;
