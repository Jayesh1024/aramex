DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Label_Allocation_RP`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Label_Allocation_RP`
(
  LabelNo_HSK BYTES OPTIONS(description="System-generated hash key representing the unique label number and version for SCD2 tracking."),
  LabelNo STRING OPTIONS(description="Primary physical tracking barcode string printed on the parcel/satchel."),
  CountryCode INT64 OPTIONS(description="Numeric international identifier for the country where the label was created."),
  Country STRING OPTIONS(description="Full string name of the country."),
  CreateDateUTC DATETIME OPTIONS(description="UTC timestamp indicating when the label record was generated in the system."),
  PickupRF STRING OPTIONS(description="Code representing the origin Route Facility managing initial collection."),
  DeliveryRF STRING OPTIONS(description="Code representing the destination Route Facility managing final-mile delivery."),
  PickupCF STRING OPTIONS(description="Code for the origin Consolidation Facility handling sorting and hub dispatch."),
  DeliveryCF STRING OPTIONS(description="Code for the destination Consolidation Facility receiving inbound freight."),
  NumberOfParcels INT64 OPTIONS(description="Total count of physical pieces or items associated with this label record."),
  SenderName STRING OPTIONS(description="Full name of the sender person or company issuing the shipment."),
  SenderLocalRF STRING OPTIONS(description="Local route facility branch assigned specifically to the sender's territory."),
  ReceiverName STRING OPTIONS(description="Full name of the destination recipient person or company."),
  ReceiverLocalRF STRING OPTIONS(description="Local route facility branch assigned specifically to the receiver's territory."),
  CustomerID INT64 OPTIONS(description="Foreign key identifier linking the shipment to the billed customer account."),
  PickupDateLocal DATETIME OPTIONS(description="Local timestamp indicating when the parcel was collected by the courier."),
  LabelColour STRING OPTIONS(description="Visual color coding printed on physical labels for rapid hub sorting."),
  LabelCost FLOAT64 OPTIONS(description="Base cost or fee charged for generating and printing the label."),
  Weight INT64 OPTIONS(description="Weight"),
  Height INT64 OPTIONS(description="Height"),
  Width INT64 OPTIONS(description="Width"),
  Length INT64 OPTIONS(description="Length"),
  Loaded DATETIME OPTIONS(description="ETL metadata timestamp indicating when this row was written to BigQuery."),
  ProcessId INT64 OPTIONS(description="Internal identifier of the Airflow execution task or pipeline that loaded the row."),
  RecordSource STRING OPTIONS(description="Name or code of the upstream system providing this label record."),
  RecordSourceId INT64 OPTIONS(description="Primary key ID from the source database table mapped to this warehouse row."),
  ValidFrom DATETIME OPTIONS(description="Start timestamp for which this specific row state is considered true/active."),
  ValidTo DATETIME OPTIONS(description="End timestamp for which this row state is active (9999-12-31 if current)."),
  IsCurrent INT64 OPTIONS(description="Flag (1=Yes, 0=No) denoting if this row is the active operational version.")
)
PARTITION BY DATE(ValidTo)
CLUSTER BY CountryCode, IsCurrent, ValidTo;
