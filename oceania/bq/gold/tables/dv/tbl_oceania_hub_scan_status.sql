CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.dv_HUB_ScanStatus`
(
  ScanStatus_HSK BYTES OPTIONS(description="Cryptographic hash key serving as the primary surrogate key for a unique scan status entity."),
  CountryName STRING OPTIONS(description="The country or geographic market where this specific scan status nomenclature is used."),
  ScanStatus STRING OPTIONS(description="Natural business description or code representing the parcel tracking event."),
  Loaded DATETIME OPTIONS(description="Timestamp when the reference record was loaded into the target data warehouse pipeline."),
  ProcessId INT64 OPTIONS(description="Background ETL or batch process execution ID."),
  RecordSource STRING OPTIONS(description="Source application or database module name that manages the scan status reference data.")
)
PARTITION BY DATE(Loaded)
CLUSTER BY CountryName, ScanStatus;
