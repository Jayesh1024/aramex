DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_FMS_LookUpTableDetail`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_FMS_LookUpTableDetail`
(
  NMId INT64 NOT NULL,
  HeaderCode STRING NOT NULL,
  ItemCode STRING NOT NULL,
  Description STRING,
  RFCode STRING NOT NULL,
  CreditTermsDays INT64,
  DaysAfterEOM INT64,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(ingestion_time);