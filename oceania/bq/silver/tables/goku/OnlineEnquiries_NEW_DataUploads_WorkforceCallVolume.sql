CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_goku_silver.OnlineEnquiries_NEW_DataUploads_WorkforceCallVolume`
(
  Id INT64 NOT NULL,
  Lob STRING NOT NULL,
  SplitSkillName STRING NOT NULL,
  Date DATE NOT NULL,
  CallsOffered INT64 NOT NULL,
  AnsweredCalls INT64 NOT NULL,
  AverageHandlingTime INT64 NOT NULL,
  RFCode STRING,
  ingestion_time TIMESTAMP,
  PRIMARY KEY (Id) NOT ENFORCED
)
PARTITION BY Date
CLUSTER BY Id
OPTIONS(
  friendly_name="OnlineEnquiries_NEW_DataUploads_WorkforceCallVolume",
  description="BigQuery table for oceania goku Silver - OnlineEnquiries_NEW_DataUploads_WorkforceCallVolume",
  labels=[("datasource", "oceania_goku"), ("environment", "prod"), ("goog-terraform-provisioned", "true"), ("program", "dragonfly")]
);