CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_goku_silver.OnlineEnquiries_NEW_dbo_API_RF_AdHocLabel_Defaults`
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