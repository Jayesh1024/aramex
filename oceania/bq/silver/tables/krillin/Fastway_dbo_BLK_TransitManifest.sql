CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_BLK_TransitManifest`
(
  CountryId INT64 NOT NULL,
  TransitManifestId INT64 NOT NULL,
  OrderNumber STRING NOT NULL,
  Location STRING NOT NULL,
  Destination STRING NOT NULL,
  TotalContainersLoaded INT64 NOT NULL,
  Status STRING NOT NULL,
  DateOpened DATETIME NOT NULL,
  DateInTransit DATETIME NOT NULL,
  DateComplete DATETIME NOT NULL,
  SendToTms BOOL NOT NULL,
  DateLastSentToTms DATETIME NOT NULL,
  Carrier STRING NOT NULL,
  CarrierRate FLOAT64 NOT NULL,
  CostPerContainer FLOAT64 NOT NULL,
  CostPerParcel FLOAT64 NOT NULL,
  CarrierInvoiceNumber STRING NOT NULL,
  TotalParcels INT64,
  LEAPeriod INT64 NOT NULL,
  LegalJourneyHours INT64 NOT NULL,
  LegalJourneyMinutes INT64 NOT NULL,
  ScheduledDepartureTime STRING NOT NULL,
  ingestion_time TIMESTAMP,
  PRIMARY KEY (TransitManifestId) NOT ENFORCED
)
PARTITION BY DATE(ingestion_time)
OPTIONS(
  friendly_name="Fastway_dbo_BLK_TransitManifest",
  description="BigQuery table for oceania Krillin Silver - Fastway_dbo_BLK_TransitManifest",
  labels=[("datasource", "oceania_krillin"), ("environment", "prod"), ("goog-terraform-provisioned", "true"), ("program", "dragonfly")]
);