CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_goku_silver.OnlineEnquiries_NEW_DataUploads_CallData`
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