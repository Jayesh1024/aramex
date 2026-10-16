DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_Franchisee_Stg`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_Franchisee_Stg`
(
  FranchiseeCode STRING,
  CountryCode INT64,
  Country STRING,
  RFId FLOAT64,
  Name STRING,
  Email STRING,
  LegalTradingEntity STRING,
  ABN STRING,
  ACN STRING,
  TaxNumber STRING,
  Add1 STRING,
  Add2 STRING,
  Add3 STRING,
  Add4 STRING,
  Phone STRING,
  Fax STRING,
  FranchiseEnquiryEmail STRING,
  State STRING,
  Suburb STRING,
  PostCode STRING,
  Phone2 STRING,
  AccountsEmail STRING,
  FMSType STRING,
  CompanyOwnedRF INT64,
  UsingWebFMSBanking INT64
)
CLUSTER BY CountryCode, Country, FranchiseeCode;
