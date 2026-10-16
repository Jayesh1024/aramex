DROP TABLE IF EXISTS `${PROJECT_ID}.${GOKU_SILVER_DATASET_ID}.OnlineEnquiries_NEW_dbo_API_RF_AdHocLabel_AllocationHistory_ConsignorConsignee`;
CREATE TABLE `${PROJECT_ID}.${GOKU_SILVER_DATASET_ID}.OnlineEnquiries_NEW_dbo_API_RF_AdHocLabel_AllocationHistory_ConsignorConsignee`
(
  Id INT64 NOT NULL,
  HistoryId INT64,
  PickupName STRING NOT NULL,
  PickupPhone STRING,
  PickupAddr1 STRING,
  PickupAddr2 STRING,
  PickupPostcode STRING NOT NULL,
  PickupTown STRING NOT NULL,
  DeliveryCompany STRING NOT NULL,
  DeliveryContactName STRING NOT NULL,
  DeliveryContactPhone STRING,
  DeliveryAddr1 STRING,
  DeliveryAddr2 STRING,
  DeliveryPostcode STRING NOT NULL,
  DeliveryTown STRING NOT NULL,
  WeightInKg FLOAT64 NOT NULL,
  Countrycode INT64 NOT NULL,
  ClientIdentifier STRING,
  PickupRfCode STRING NOT NULL,
  DeliveryEmailAddress STRING,
  LengthInCm FLOAT64,
  WidthInCm FLOAT64,
  HeightInCm FLOAT64,
  CubicWeight FLOAT64,
  PickupCompany STRING,
  DeliveryInstruction1 STRING,
  DeliveryInstruction2 STRING,
  DeliveryInstruction3 STRING,
  DeliveryContactMobile STRING,
  PickupEmailAddress STRING,
  PickupContactMobile STRING,
  ingestion_time TIMESTAMP,
  PRIMARY KEY (Id) NOT ENFORCED
)
CLUSTER BY Id
OPTIONS(
  friendly_name="OnlineEnquiries_NEW_dbo_API_RF_AdHocLabel_AllocationHistory_ConsignorConsignee",
  description="BigQuery table for oceania goku Silver - OnlineEnquiries_NEW_dbo_API_RF_AdHocLabel_AllocationHistory_ConsignorConsignee",
  labels=[("datasource", "oceania_goku"), ("environment", "prod"), ("goog-terraform-provisioned", "true"), ("program", "dragonfly")]
);