DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_RF`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_RF`
(
  FranchiseeCode_HSK BYTES OPTIONS(description="Hashed surrogate key uniquely identifying the Regional Franchisee depot record."),
  FranchiseeCode STRING OPTIONS(description="Regional Franchisee (RF) depot terminal short-code identifier."),
  CountryCode FLOAT64 OPTIONS(description="Standardized numeric country identifier key."),
  RFId FLOAT64 OPTIONS(description="Internal system primary key or database ID for the Regional Franchisee depot."),
  Name STRING OPTIONS(description="Descriptive commercial or geographic name of the Regional Franchisee depot terminal."),
  LegalTradingEntity STRING OPTIONS(description="Official registered legal corporate business name of the Franchisee entity."),
  TaxNumber STRING OPTIONS(description="Registered tax identification number (e.g., GST or VAT registration number)."),
  ABN STRING OPTIONS(description="Australian Business Number (ABN) assigned to the regional franchise entity."),
  ACN STRING OPTIONS(description="Australian Company Number (ACN) assigned to the corporate franchise entity."),
  Phone STRING OPTIONS(description="Primary operational telephone contact number for the depot terminal."),
  Fax STRING OPTIONS(description="Facsimile transmission contact number for the depot office."),
  Address STRING OPTIONS(description="Complete physical street address of the Regional Franchisee depot facility."),
  Loaded DATETIME OPTIONS(description="System timestamp recording when the record was ingested into the data warehouse."),
  ProcessId INT64 OPTIONS(description="Background ETL or batch execution process job identifier."),
  RecordSource STRING OPTIONS(description="Source system or database table name originating the franchisee record."),
  ValidFrom DATETIME OPTIONS(description="Effective calendar start timestamp for this historical satellite dimension version."),
  ValidTo DATETIME OPTIONS(description="Effective calendar expiry timestamp for this historical satellite dimension version."),
  IsCurrent INT64 OPTIONS(description="Boolean flag indicating whether this is the active current version of the depot record."),
  CompanyOwnedRF INT64 OPTIONS(description="Boolean status flag defining whether the depot is corporate-owned or independently franchised."),
  UsingWebFMSBanking INT64 OPTIONS(description="Boolean configuration flag indicating whether the franchise utilizes web FMS banking integrations.")
)
PARTITION BY DATE(ValidTo)
CLUSTER BY IsCurrent, FranchiseeCode, ProcessId;
