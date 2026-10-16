DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.FWFastlabel_dbo_fl_CustomerLabelAliasScannedNoCon`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.FWFastlabel_dbo_fl_CustomerLabelAliasScannedNoCon`
(
  CustomerLabelAliasScannedNoConId INT64 NOT NULL,
  CountryId INT64 NOT NULL,
  CustomerId INT64 NOT NULL,
  LabelExternal STRING NOT NULL,
  LabelAllocated STRING NOT NULL,
  LabelUsed STRING NOT NULL,
  ConId INT64 NOT NULL,
  ProductId INT64 NOT NULL,
  UpdatedOn DATETIME NOT NULL,
  UpdatedBy STRING NOT NULL,
  ingestion_time TIMESTAMP,
  PRIMARY KEY (CustomerLabelAliasScannedNoConId) NOT ENFORCED
)
PARTITION BY DATE(ingestion_time)
OPTIONS(
  friendly_name="FWFastlabel_dbo_fl_CustomerLabelAliasScannedNoCon",
  description="BigQuery table for oceania Krillin Silver - FWFastlabel_dbo_fl_CustomerLabelAliasScannedNoCon",
  labels=[("datasource", "oceania_krillin"), ("environment", "prod"), ("goog-terraform-provisioned", "true"), ("program", "dragonfly")]
);