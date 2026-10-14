CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.Staging_KPI_Labels_Stg`
(
  ID STRING,
  LabelNo STRING,
  Loaded DATETIME,
  ProcessId INT64
)
PARTITION BY DATE(Loaded)
CLUSTER BY ID, LabelNo;
