DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Label_Allocation_IFS`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Label_Allocation_IFS`
(
  LabelNo_HSK BYTES OPTIONS(description="Cryptographic hash key generated from the primary barcode for indexing/lookup."),
  LabelNo STRING OPTIONS(description="Natural physical tracking barcode number printed on or assigned to the item."),
  CountryCode INT64 OPTIONS(description="Numeric international country identifier associated with the label issuance."),
  Country STRING OPTIONS(description="Full country name corresponding to the primary country code."),
  PickupTown STRING OPTIONS(description="Name of the suburb or town where the parcel collection originated."),
  PickupPostcode STRING OPTIONS(description="Postal code defining the origin collection territory."),
  DeliveryTown STRING OPTIONS(description="Name of the target suburb or town for final-mile delivery."),
  DeliveryPostcode STRING OPTIONS(description="Postal code defining the destination delivery territory."),
  ClientId STRING OPTIONS(description="External client or merchant account identifier linked to the parcel creation event."),
  CustomerID INT64 OPTIONS(description="Foreign key identifying the customer account to which the parcel was billed."),
  ManifestId INT64 OPTIONS(description="Foreign key connecting the label record to a batch dispatch manifest."),
  ConDate STRING OPTIONS(description="Date string indicating when the parent consignment was created."),
  DeliveryCountryCode INT64 OPTIONS(description="Numeric international country identifier for the final destination location."),
  DeliveryCountry STRING OPTIONS(description="Full country name of the target delivery location."),
  CollectionCountryCode INT64 OPTIONS(description="Numeric international country identifier for the pickup location."),
  CollectionCountry STRING OPTIONS(description="Full country name of the pickup location."),
  DeliveryRF STRING OPTIONS(description="Code representing the destination route facility depot managing final-mile delivery."),
  CollectionRF STRING OPTIONS(description="Code representing the originating route facility depot managing first-mile pickup."),
  Quantity INT64 OPTIONS(description="Total count of physical items or pieces covered under this specific label record."),
  Weight FLOAT64 OPTIONS(description="Declared or measured physical mass of the item ."),
  Width FLOAT64 OPTIONS(description="Physical width measurement of the package ."),
  Length FLOAT64 OPTIONS(description="Physical length measurement of the package ."),
  Height FLOAT64 OPTIONS(description="Physical height measurement of the package ."),
  DateInserted DATETIME OPTIONS(description="Date and time when this movement record was first logged into the staging table."),
  RecordId INT64 OPTIONS(description="Primary surrogate record identifier from the source staging database."),
  Loaded DATETIME OPTIONS(description="Timestamp when the record was loaded into the target data warehouse pipeline."),
  ProcessId INT64 OPTIONS(description="Background ETL or batch process execution ID."),
  RecordSource STRING OPTIONS(description="Source database module or application name."),
  RecordSourceId INT64 OPTIONS(description="Primary key reference from the upstream origin system record."),
  ValidFrom DATETIME OPTIONS(description="Temporal timestamp indicating when this record version became active."),
  ValidTo DATETIME OPTIONS(description="Temporal timestamp indicating when this record version expired."),
  IsCurrent INT64 OPTIONS(description="Flag (1=Active/Current, 0=Historical) denoting the active version."),
  UniqueParcelIdentifier STRING OPTIONS(description="Global unique tracking identifier assigned to the parcel across all logistics networks.")
)
PARTITION BY DATE(ValidTo)
CLUSTER BY CountryCode, IsCurrent, RecordId;
