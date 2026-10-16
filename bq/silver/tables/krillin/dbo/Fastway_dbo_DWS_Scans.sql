DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_DWS_Scans`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_DWS_Scans`
(
  DWSId INT64 NOT NULL,
  Country INT64 NOT NULL,
  Label STRING NOT NULL,
  DeadWeightKg FLOAT64 NOT NULL,
  LengthCM FLOAT64 NOT NULL,
  WidthCM FLOAT64 NOT NULL,
  HeightCM FLOAT64 NOT NULL,
  NumberOfExcess INT64 NOT NULL,
  ExcessString STRING NOT NULL,
  LabelsString STRING,
  Processed BOOL NOT NULL,
  Underticketed BOOL NOT NULL,
  OriginalSale FLOAT64 NOT NULL,
  ExpectedPrice FLOAT64 NOT NULL,
  ImportedDate DATETIME NOT NULL,
  ProcessedDate DATETIME NOT NULL,
  Comment STRING NOT NULL,
  ProcessingRF STRING NOT NULL,
  LastProcessingAttempt DATETIME NOT NULL,
  CustomerId INT64,
  PickRf STRING,
  DelRf STRING,
  SaleRf STRING,
  ScanDate DATETIME,
  ScanTime STRING,
  ingestion_time TIMESTAMP,
  PRIMARY KEY (DWSId) NOT ENFORCED
)
PARTITION BY DATE(ImportedDate)
CLUSTER BY DWSId
OPTIONS(
  friendly_name="Fastway_dbo_DWS_Scans",
  description="BigQuery table for oceania krillin Silver - Fastway_dbo_DWS_Scans",
  labels=[("datasource", "oceania_krillin"), ("environment", "prod"), ("goog-terraform-provisioned", "true"), ("program", "dragonfly")]
);