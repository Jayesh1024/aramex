CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_vegeta_silver.FastwayReports_dbo_LabelMaster_Alias`
(
  OriginalLabelNo STRING NOT NULL,
  ChildLabelNo STRING NOT NULL,
  CreateDateUTC DATETIME NOT NULL,
  CustomerId INT64,
  CarrierId INT64,
  ingestion_time TIMESTAMP
)
DEFAULT COLLATE ''
CLUSTER BY OriginalLabelNo, ChildLabelNo;