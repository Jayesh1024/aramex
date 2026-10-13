CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_vegeta_silver.Fastway_ReplicaTables_dbo_Replica_Fastway_status`
(
  CountryCode INT64 NOT NULL,
  Code STRING NOT NULL,
  Description STRING,
  ExtendedDescription STRING NOT NULL,
  MoreDetail BYTES NOT NULL,
  ShowToCustomer BOOL NOT NULL,
  Misdirected BOOL NOT NULL,
  LeftByCF BOOL NOT NULL,
  Undeliverable BOOL NOT NULL,
  CageScan BOOL NOT NULL,
  ExcludeFromMFYBilling BOOL,
  ingestion_time TIMESTAMP,
  PRIMARY KEY (CountryCode, Code) NOT ENFORCED
)
CLUSTER BY CountryCode, Code
OPTIONS(
  friendly_name="Fastway_ReplicaTables_dbo_Replica_Fastway_status",
  description="BigQuery table for oceania vegeta Silver - Fastway_ReplicaTables_dbo_Replica_Fastway_status",
  labels=[("datasource", "oceania_vegeta"), ("environment", "prod"), ("goog-terraform-provisioned", "true"), ("program", "dragonfly")]
);