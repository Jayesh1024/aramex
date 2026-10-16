DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Label_Allocation_DL`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Label_Allocation_DL`
(
  LabelNo_HSK BYTES OPTIONS(description="Surrogate hash of the label barcode for optimized indexing."),
  LabelNo STRING OPTIONS(description="Physical tracking barcode string."),
  CountryCode INT64 OPTIONS(description="Numeric international country identifier."),
  Country STRING OPTIONS(description="Full country name."),
  PickupRF STRING OPTIONS(description="The facility code where the parcel collection originated."),
  LabelColour STRING OPTIONS(description="Classification for pre-printed label zones or product tiers."),
  Price FLOAT64 OPTIONS(description="Final charged value for the label/service."),
  Reference STRING OPTIONS(description="User-defined reference."),
  CreateDateLocal DATETIME OPTIONS(description="Date/time of record creation in local facility time."),
  OESCustomerID INT64 OPTIONS(description="Customer link in the Online Entry System."),
  FMSInvoiceID INT64 OPTIONS(description="Linked invoice reference in the Freight Management System."),
  FMSProductID INT64 OPTIONS(description="Shipping service product code from FMS."),
  FKSource STRING OPTIONS(description="Identification of the upstream system providing the foreign key."),
  FKID INT64 OPTIONS(description="Primary key reference from the upstream source system."),
  ParcelLength FLOAT64 OPTIONS(description="Physical package length."),
  ParcelWidth FLOAT64 OPTIONS(description="Physical package width."),
  ParcelHeight FLOAT64 OPTIONS(description="Physical package height."),
  ParcelWeight FLOAT64 OPTIONS(description="Declared or measured physical dead weight of the item."),
  ParcelCubicWeight FLOAT64 OPTIONS(description="Volumetric weight calculation based on package dimensions."),
  Loaded DATETIME OPTIONS(description="Date and time the parcel was scanned onto a transit vehicle."),
  ProcessId INT64 OPTIONS(description="Identifier for the ETL or batch process that created this record."),
  RecordSource STRING OPTIONS(description="Source system name or module that generated the record."),
  RecordSourceId INT64 OPTIONS(description="Unique identifier from the RecordSource module."),
  ValidFrom DATETIME OPTIONS(description="Temporal start timestamp indicating when this record version became effective."),
  ValidTo DATETIME OPTIONS(description="Temporal end timestamp indicating when this record version expired."),
  IsCurrent INT64 OPTIONS(description="Flag (1=Current, 0=Historical) denoting the active version of the record."),
  GroupTransId STRING OPTIONS(description="Identifier linking multiple parcel records under a single transaction.")
)
PARTITION BY DATE(CreateDateLocal)
CLUSTER BY CountryCode, IsCurrent, LabelNo, RecordSourceId;
