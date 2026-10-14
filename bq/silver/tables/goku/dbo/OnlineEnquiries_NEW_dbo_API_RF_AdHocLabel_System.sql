CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_goku_silver.OnlineEnquiries_NEW_dbo_API_RF_AdHocLabel_System`
(
  SystemID INT64 NOT NULL,
  System STRING,
  ingestion_time TIMESTAMP,
  PRIMARY KEY (SystemID) NOT ENFORCED
)
CLUSTER BY SystemID
OPTIONS(
  friendly_name="OnlineEnquiries_NEW_dbo_API_RF_AdHocLabel_System",
  description="BigQuery table for oceania goku Silver - OnlineEnquiries_NEW_dbo_API_RF_AdHocLabel_System",
  labels=[("datasource", "oceania_goku"), ("environment", "prod"), ("goog-terraform-provisioned", "true"), ("program", "dragonfly")]
);