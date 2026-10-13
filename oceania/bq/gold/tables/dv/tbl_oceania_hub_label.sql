CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.dv_HUB_Label`
(
  LabelNo_HSK BYTES OPTIONS(description="Cryptographic hash key serving as the primary surrogate key for a unique parcel label identity."),
  LabelNo STRING OPTIONS(description="Natural physical tracking barcode number printed on or assigned to the parcel."),
  Loaded DATETIME OPTIONS(description="Timestamp when this unique label identity was first loaded into the data warehouse."),
  ProcessId INT64 OPTIONS(description="Background ETL or batch process execution ID."),
  RecordSource STRING OPTIONS(description="Source application or database module that first registered or scanned this distinct label.")
)
PARTITION BY DATE(Loaded)
CLUSTER BY LabelNo, RecordSource, Loaded;
