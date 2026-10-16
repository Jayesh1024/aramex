DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Label_Allocation_FL`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Label_Allocation_FL`
(
  LabelNo_HSK BYTES OPTIONS(description="Cryptographic hash key (e.g., SHA256) generated from the primary label barcode for fast indexing/lookup."),
  LabelNo STRING OPTIONS(description="Natural physical tracking barcode number printed on or assigned to the parcel/satchel."),
  CountryCode INT64 OPTIONS(description="Numeric international country identifier associated with the label issuance."),
  Country STRING OPTIONS(description="Full country name corresponding to the country code."),
  CustomerID INT64 OPTIONS(description="Foreign key identifying the customer account to which the label was allocated or billed."),
  ClientID STRING OPTIONS(description="External client or platform identifier linked to the label creation event."),
  CreateDate DATETIME OPTIONS(description="Date and time when the label record was initially created in the system."),
  LabelPrinted DATETIME OPTIONS(description="Date and time when the physical label barcode was actually generated/printed."),
  ConsumedByCustomerUserID INT64 OPTIONS(description="Foreign key of the customer portal user account that generated or used the label."),
  LblColour STRING OPTIONS(description="Color classification representing pre-printed label zones, product tiers, or weight classes."),
  LblPrice FLOAT64 OPTIONS(description="Primary unit price or charge associated with purchasing or printing the label."),
  LblPrice1 FLOAT64 OPTIONS(description="Additional price component, surcharge, or secondary tariff rate applied to the label."),
  Reference STRING OPTIONS(description="Customer's custom reference, order number, or invoice code attached to the label."),
  Packaging STRING OPTIONS(description="Type of packaging material associated with the label."),
  Weight FLOAT64 OPTIONS(description="Declared or measured physical dead weight of the item in kilograms."),
  WeightCubic FLOAT64 OPTIONS(description="Calculated volumetric weight based on length, width, and height dimensions."),
  Length FLOAT64 OPTIONS(description="Physical length measurement of the package in centimeters."),
  Width FLOAT64 OPTIONS(description="Physical width measurement of the package in centimeters."),
  Height FLOAT64 OPTIONS(description="Physical height measurement of the package in centimeters."),
  ManifestID INT64 OPTIONS(description="Foreign key connecting the label to a batch shipping dispatch manifest."),
  Town STRING OPTIONS(description="Destination delivery suburb or town name associated with the label."),
  PostCode STRING OPTIONS(description="Destination postal code used for sorting and rating the label."),
  destRF STRING OPTIONS(description="Code representing the destination route facility depot handling final-mile delivery."),
  Loaded DATETIME OPTIONS(description="Date and time when the label was scanned onto a transit container or vehicle."),
  ProcessId INT64 OPTIONS(description="Background ETL or system batch process execution ID."),
  RecordSource STRING OPTIONS(description="Source system name or module that generated the label event."),
  RecordSourceId INT64 OPTIONS(description="Primary key reference from the upstream origin system record."),
  ValidFrom DATETIME OPTIONS(description="Temporal timestamp indicating when this label record state became effective."),
  ValidTo DATETIME OPTIONS(description="Temporal timestamp indicating when this label record state expired (NULL/future if active)."),
  IsCurrent INT64 OPTIONS(description="Flag (1=Active/Current, 0=Historical) denoting if this is the active label record version."),
  ConsignmentID INT64 OPTIONS(description="Foreign key linking this physical label to its parent freight consignment.")
)
PARTITION BY DATETIME_TRUNC(CreateDate, MONTH)
CLUSTER BY CountryCode, IsCurrent, LabelNo;
