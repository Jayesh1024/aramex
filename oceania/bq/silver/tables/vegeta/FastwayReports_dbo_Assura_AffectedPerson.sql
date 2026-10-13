CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_vegeta_silver.FastwayReports_dbo_Assura_AffectedPerson`
(
  ObjectId INT64 NOT NULL,
  EventObjectId INT64,
  Person STRING,
  ReportingClassification STRING,
  AffectedPersonType STRING,
  CausedBy STRING,
  ingestion_time TIMESTAMP,
  PRIMARY KEY (ObjectId) NOT ENFORCED
)
PARTITION BY DATE(ingestion_time)
OPTIONS(
  friendly_name="FastwayReports_dbo_Assura_AffectedPerson",
  description="BigQuery table for oceania Krillin Silver - FastwayReports_dbo_Assura_AffectedPerson",
  labels=[("datasource", "oceania_vegeta"), ("environment", "prod"), ("goog-terraform-provisioned", "true"), ("program", "dragonfly")]
);