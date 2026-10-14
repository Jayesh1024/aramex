CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.FastLabelServer_dbo_ConsignmentItem`
(
  CountryId INT64 NOT NULL,
  CustomerId INT64 NOT NULL,
  Id INT64 NOT NULL,
  Version INT64,
  ConsignmentId INT64,
  LineNo INT64,
  Reference STRING,
  ServiceTypeId INT64,
  WeightDead FLOAT64,
  WeightCubic FLOAT64,
  Length FLOAT64,
  Width FLOAT64,
  Height FLOAT64,
  ScannedLabel STRING,
  ScannedDate DATETIME,
  ScannedCourierCode STRING,
  DispatchedNotificationDate DATETIME,
  UpdatedOn DATETIME,
  UpdatedBy STRING,
  CreatedOn DATETIME,
  CreatedBy STRING,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(CreatedOn);