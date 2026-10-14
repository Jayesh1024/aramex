CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.Staging_LoadControl`
(
  RecordSource STRING NOT NULL,
  DatasetName STRING NOT NULL,
  ColumnName STRING NOT NULL,
  Description STRING NOT NULL,
  LastValue STRING,
  DestinationTable STRING,
  JobName STRING
);
