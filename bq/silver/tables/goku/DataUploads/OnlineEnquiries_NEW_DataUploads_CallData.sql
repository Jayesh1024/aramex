DROP TABLE IF EXISTS `${PROJECT_ID}.${GOKU_SILVER_DATASET_ID}.OnlineEnquiries_NEW_DataUploads_CallData`;
CREATE TABLE `${PROJECT_ID}.${GOKU_SILVER_DATASET_ID}.OnlineEnquiries_NEW_DataUploads_CallData`
(
  Id INT64 NOT NULL,
  CountryCode INT64 NOT NULL,
  LabelNumber STRING,
  Depot STRING,
  TransactionType STRING,
  Created DATETIME,
  NationalCustomer STRING,
  RFCode STRING,
  ingestion_time TIMESTAMP,
  PRIMARY KEY (Id) NOT ENFORCED
)
PARTITION BY DATE(Created)
CLUSTER BY Id
OPTIONS(
  friendly_name="OnlineEnquiries_NEW_DataUploads_CallData",
  description="BigQuery table for oceania goku Silver - OnlineEnquiries_NEW_DataUploads_CallData",
  labels=[("datasource", "oceania_goku"), ("environment", "prod"), ("goog-terraform-provisioned", "true"), ("program", "dragonfly")]
);