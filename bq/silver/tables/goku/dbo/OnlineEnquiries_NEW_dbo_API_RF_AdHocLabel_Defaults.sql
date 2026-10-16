DROP TABLE IF EXISTS `${PROJECT_ID}.${GOKU_SILVER_DATASET_ID}.OnlineEnquiries_NEW_dbo_API_RF_AdHocLabel_Defaults`;
CREATE TABLE `${PROJECT_ID}.${GOKU_SILVER_DATASET_ID}.OnlineEnquiries_NEW_dbo_API_RF_AdHocLabel_Defaults`
(
  SystemID INT64 NOT NULL,
  Colour STRING NOT NULL,
  CountryCode INT64 NOT NULL,
  Default_Prefix STRING NOT NULL,
  Default_CostExGST NUMERIC NOT NULL,
  AddOnAdminFeeExGST NUMERIC NOT NULL,
  ProfitValueExGST NUMERIC NOT NULL,
  WeightBreak1 FLOAT64,
  WeightBreak2 FLOAT64,
  MaxWeightForPrice FLOAT64,
  ingestion_time TIMESTAMP,
  PRIMARY KEY (SystemID, Colour, CountryCode, Default_Prefix) NOT ENFORCED
)
CLUSTER BY SystemID, Colour, CountryCode, Default_Prefix
OPTIONS(
  friendly_name="OnlineEnquiries_NEW_dbo_API_RF_AdHocLabel_Defaults",
  description="BigQuery table for oceania goku Silver - OnlineEnquiries_NEW_dbo_API_RF_AdHocLabel_Defaults",
  labels=[("datasource", "oceania_goku"), ("environment", "prod"), ("goog-terraform-provisioned", "true"), ("program", "dragonfly")]
);