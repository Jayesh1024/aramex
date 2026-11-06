DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Address`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Address`
(
  Address_HSK BYTES NOT NULL OPTIONS(description="Hashed surrogate key uniquely identifying the physical or postal address record."),
  AddressLine1 STRING OPTIONS(description="Primary street address line details (e.g., street name and house/unit number)."),
  AddressLine2 STRING OPTIONS(description="Secondary street address line details (e.g., suite, floor, or building name)."),
  Town STRING OPTIONS(description="Geographic town, city, or suburb locality name."),
  State STRING OPTIONS(description="State, territory, or regional province short-code or name."),
  Postcode STRING OPTIONS(description="Standardized postal code or ZIP code associated with the geographic address."),
  CountryCode INT64 OPTIONS(description="Standardized numeric country identifier key."),
  CountryName STRING OPTIONS(description="Official localized country name context."),
  AddressKey STRING NOT NULL OPTIONS(description="Concatenated composite address key string used for deduplication and matching."),
  Loaded DATETIME NOT NULL OPTIONS(description="System timestamp recording when the record was ingested into the data warehouse."),
  ProcessId INT64 NOT NULL OPTIONS(description="Background ETL or batch execution process job identifier."),
  RecordSource STRING NOT NULL OPTIONS(description="Source system or database table name originating the address record."),
  RecordSourceId INT64 OPTIONS(description="Primary surrogate key or record ID in the originating source system table."),
  ValidFrom DATETIME OPTIONS(description="Effective calendar start timestamp for this satellite address record version."),
  ValidTo DATETIME OPTIONS(description="Effective calendar expiry timestamp for this satellite address record version."),
  IsCurrent INT64 OPTIONS(description="Boolean flag indicating whether this is the active current version of the address record.")
);
