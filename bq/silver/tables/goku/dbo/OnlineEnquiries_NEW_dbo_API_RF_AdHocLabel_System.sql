DROP TABLE IF EXISTS `${PROJECT_ID}.${GOKU_SILVER_DATASET_ID}.OnlineEnquiries_NEW_dbo_API_RF_AdHocLabel_System`;
CREATE TABLE `${PROJECT_ID}.${GOKU_SILVER_DATASET_ID}.OnlineEnquiries_NEW_dbo_API_RF_AdHocLabel_System`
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