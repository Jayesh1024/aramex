DROP TABLE IF EXISTS `${PROJECT_ID}.${GOKU_SILVER_DATASET_ID}.OnlineEnquiries_NEW_dbo_DynamicLabels_Costs_Customer`;
CREATE TABLE `${PROJECT_ID}.${GOKU_SILVER_DATASET_ID}.OnlineEnquiries_NEW_dbo_DynamicLabels_Costs_Customer`
(
  ID INT64 NOT NULL,
  SystemID INT64 NOT NULL,
  CustomerID INT64 NOT NULL,
  PickupRF STRING NOT NULL,
  Colour STRING NOT NULL,
  CostExGST NUMERIC,
  Prefix STRING,
  W1 INT64,
  W2 INT64,
  MaxWeightForPrice FLOAT64 NOT NULL,
  AddOnAdminFeeExGST NUMERIC NOT NULL,
  ProfitValueExGST NUMERIC NOT NULL,
  Markup NUMERIC NOT NULL,
  IsFastLabelPricing BOOL NOT NULL,
  IsFastLabelWeights BOOL NOT NULL,
  ingestion_time TIMESTAMP,
  PRIMARY KEY (ID) NOT ENFORCED
)
CLUSTER BY ID
OPTIONS(
  friendly_name="OnlineEnquiries_NEW_dbo_DynamicLabels_Costs_Customer",
  description="BigQuery table for oceania goku Silver - OnlineEnquiries_NEW_dbo_DynamicLabels_Costs_Customer",
  labels=[("datasource", "oceania_goku"), ("environment", "prod"), ("goog-terraform-provisioned", "true"), ("program", "dragonfly")]
);