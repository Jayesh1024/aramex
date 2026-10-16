DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_CF`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_CF`
(
  Courier_HSK BYTES OPTIONS(description="Cryptographic hash key serving as the primary surrogate key for a unique courier record."),
  RFCode STRING OPTIONS(description="Code of the regional depot or franchise that manages this courier."),
  CourierNumber STRING OPTIONS(description="Natural business identifier or operational ID assigned to the courier/driver."),
  Name STRING OPTIONS(description="Full registered name of the courier driver or the courier franchisee entity. Contains PII."),
  ShortName STRING OPTIONS(description="Abbreviated name, alias, or operational handle used for the courier."),
  CFName STRING OPTIONS(description="Official business name if the courier operates as an independent Courier Franchise (CF)."),
  Address STRING OPTIONS(description="Physical residential or business address registered to the courier. Contains Direct PII."),
  EmailAddress STRING OPTIONS(description="Contact email address for the courier. Contains Direct PII."),
  PhoneNumber STRING OPTIONS(description="Primary fixed-line telephone number for the courier. Contains Direct PII."),
  MobileNumber STRING OPTIONS(description="Cellular/Mobile phone number used by the driver for operational contact. Contains Direct PII."),
  BlackbayRouteId INT64 OPTIONS(description="Identifier linking the courier to a specific route in the driver mobility/scanning application (e.g., Blackbay)."),
  CourierGroup STRING OPTIONS(description="Categorization of the courier type (e.g., Linehaul, Final-Mile, Relief Driver)."),
  CFOwnershipModel STRING OPTIONS(description="Defines the business structure of the courier (e.g., Company Owned, Independent Franchise)."),
  Loaded DATETIME OPTIONS(description="Timestamp when the record was loaded into the target data warehouse pipeline."),
  ProcessId INT64 OPTIONS(description="Background ETL or batch process execution ID."),
  RecordSource STRING OPTIONS(description="Source application or database module managing the courier master data."),
  ValidFrom DATETIME OPTIONS(description="Temporal timestamp indicating when this specific version of the courier's data became active."),
  ValidTo DATETIME OPTIONS(description="Temporal timestamp indicating when this specific version of the courier's data expired."),
  IsCurrent INT64 OPTIONS(description="Flag (1=Active/Current, 0=Historical) denoting the active version of the record."),
  Inactive INT64 OPTIONS(description="Flag (1=Inactive, 0=Active) indicating if the courier is currently suspended, terminated, or off-duty."),
  ParcelConnectCFTerritory STRING OPTIONS(description="Specific regional territory code assigned to the courier for alternative Pick-Up/Drop-Off (PUDO) networks.")
)
PARTITION BY DATETIME_TRUNC(ValidFrom, MONTH)
CLUSTER BY IsCurrent, RFCode, CourierNumber;
