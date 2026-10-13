CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_vegeta_silver.FastwayReports_dbo_TrackAndTraceDataP`
(
  ID INT64 NOT NULL,
  RecordID INT64,
  CountryCode INT64,
  ScanType STRING,
  Status STRING,
  LabelNo STRING,
  FranchiseeCode STRING,
  FranchiseName STRING,
  CourierNo STRING,
  UploadDate DATE,
  ScanDate DATETIME NOT NULL,
  Comment STRING,
  ContactName STRING,
  Company STRING,
  Address STRING,
  ShowToCustomer BOOL,
  Signature STRING,
  RecordCreateDate DATETIME,
  CageID STRING,
  ProductId INT64,
  iLocate STRING,
  PacketActionMessageId INT64,
  Latitude NUMERIC,
  Longitude NUMERIC,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(ScanDate);