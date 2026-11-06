DROP TABLE IF EXISTS `${PROJECT_ID}.${VEGETA_SILVER_DATASET_ID}.FastwayReports_dbo_TrackAndTraceData_SignatureAI`;
CREATE TABLE `${PROJECT_ID}.${VEGETA_SILVER_DATASET_ID}.FastwayReports_dbo_TrackAndTraceData_SignatureAI`
(
  TrackAndTraceId INT64 NOT NULL,
  AILabel STRING,
  AIScore FLOAT64,
  AIVersion INT64,
  UserLabel STRING,
  ValidatedByUsername STRING,
  CourierNo STRING NOT NULL,
  FranchiseeCode STRING NOT NULL,
  ScanDate DATETIME NOT NULL,
  LastUpdatedOn DATETIME NOT NULL,
  TrainingLabel STRING,
  ingestion_time TIMESTAMP,
  PRIMARY KEY (TrackAndTraceId) NOT ENFORCED
)
PARTITION BY DATE(ingestion_time)
OPTIONS(
  friendly_name="FastwayReports_dbo_TrackAndTraceData_SignatureAI",
  description="BigQuery table for oceania Krillin Silver - FastwayReports_dbo_TrackAndTraceData_SignatureAI",
  labels=[("datasource", "oceania_vegeta"), ("environment", "prod"), ("program", "dragonfly")]
);