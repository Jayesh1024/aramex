CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.Staging_BLK_ContainerManifestContents_Stg`
(
  ContainerManifestId INT64,
  LabelNo STRING,
  ScanDate DATETIME,
  ScanUserId INT64,
  Destination STRING,
  MixedManifestId INT64,
  Weight FLOAT64,
  CF STRING
)
PARTITION BY DATE(ScanDate)
CLUSTER BY ContainerManifestId, CF, LabelNo;
