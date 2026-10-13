CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.FWFastlabel_dbo_fl_PLBSInvoiceHeader`
(
  PLBSInvoiceHeaderId INT64 NOT NULL,
  PLBSBatchId INT64 NOT NULL,
  DeliveryRF STRING NOT NULL,
  PickupRF STRING NOT NULL,
  CountryId INT64 NOT NULL,
  PickupRFInvoiceNo INT64 NOT NULL,
  PickupRFInvoiceDate DATETIME NOT NULL,
  Price NUMERIC NOT NULL,
  Tax NUMERIC NOT NULL,
  Total NUMERIC NOT NULL,
  Released BOOL NOT NULL,
  DeliveryRFLegalEntity INT64 NOT NULL,
  BatchingProcessed BOOL NOT NULL,
  ingestion_time TIMESTAMP,
  PRIMARY KEY (PLBSInvoiceHeaderId) NOT ENFORCED
)
PARTITION BY DATE(ingestion_time)
OPTIONS(
  friendly_name="FWFastlabel_dbo_fl_PLBSInvoiceHeader",
  description="BigQuery table for oceania Krillin Silver - FWFastlabel_dbo_fl_PLBSInvoiceHeader",
  labels=[("datasource", "oceania_krillin"), ("environment", "prod"), ("goog-terraform-provisioned", "true"), ("program", "dragonfly")]
);