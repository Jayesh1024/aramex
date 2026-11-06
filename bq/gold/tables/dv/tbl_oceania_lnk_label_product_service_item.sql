DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LNK_Label_Product_ServiceItem`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LNK_Label_Product_ServiceItem`
(
  Label_Product_ServiceItem_HSK BYTES OPTIONS(description="System-generated hash surrogate key representing the unique link between label, product, and service item."),
  LabelNo_HSK BYTES OPTIONS(description="System-generated hash surrogate key representing the unique label number."),
  Product_HSK BYTES OPTIONS(description="System-generated hash surrogate key representing the product."),
  ServiceItem_HSK BYTES OPTIONS(description="System-generated hash surrogate key representing the service item."),
  LabelNo STRING OPTIONS(description="Physical tracking or barcode number printed on the parcel/satchel."),
  Country STRING OPTIONS(description="Destination country or territory name."),
  ProductCode STRING OPTIONS(description="Unique code identifying the product or service category."),
  ServiceItem STRING OPTIONS(description="Name or description of the specific service item or delivery instruction."),
  Loaded DATETIME OPTIONS(description="Timestamp marking when the record was ingested into the data warehouse."),
  ProcessId INT64 OPTIONS(description="Identifier of the process or execution job that loaded the record."),
  RecordSource STRING OPTIONS(description="System of record or upstream integration platform providing the original record."),
  RecordSourceId INT64 OPTIONS(description="Unique identifier or hash key for the record within the source system.")
)
PARTITION BY DATE(Loaded);
