DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_BBA_ContainerMaster`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_BBA_ContainerMaster`
(
  CountryCode FLOAT64 NOT NULL,
  Container STRING NOT NULL,
  LoadUnLoad STRING NOT NULL,
  LastLocation STRING NOT NULL,
  FirstDate DATETIME NOT NULL,
  FirstTime STRING NOT NULL,
  LastDate DATETIME NOT NULL,
  LastTime STRING NOT NULL,
  FirstDateProcessed DATETIME NOT NULL,
  FirstTimeProcessed STRING NOT NULL,
  LastDateProcessed DATETIME NOT NULL,
  LastTimeProcessed STRING NOT NULL,
  ParentContainer STRING NOT NULL,
  CurrentDestination STRING NOT NULL,
  CurrentLocation STRING NOT NULL,
  TruckOrContainer STRING NOT NULL,
  ingestion_time TIMESTAMP
)
OPTIONS(
  friendly_name="Fastway_dbo_BBA_ContainerMaster",
  description="BigQuery table for oceania krillin Silver - Fastway_dbo_BBA_ContainerMaster",
  labels=[("datasource", "oceania_krillin"), ("environment", "prod"), ("goog-terraform-provisioned", "true"), ("program", "dragonfly")]
);