DROP TABLE IF EXISTS `${PROJECT_ID}.${GOKU_SILVER_DATASET_ID}.OnlineEnquiries_NEW_DataUploads_NzClaims`;
CREATE TABLE `${PROJECT_ID}.${GOKU_SILVER_DATASET_ID}.OnlineEnquiries_NEW_DataUploads_NzClaims`
(
  Id INT64 NOT NULL,
  Date DATETIME,
  CustomerName STRING,
  CustomerCode STRING,
  CustomerEmail STRING,
  Agent STRING,
  ClaimNo STRING,
  ClaimType STRING,
  PickUpRF STRING,
  PickupCF STRING,
  DeliveryRF STRING,
  DeliveryCF STRING,
  LabelNumber STRING,
  Declined STRING,
  LastUpdate DATETIME,
  ReceiverName STRING,
  DescriptionOfGoods STRING,
  CostOfGoods NUMERIC,
  CustomerInvoiceNo STRING,
  Decision STRING,
  Comments STRING,
  CustomerGSTRegistered STRING,
  GstToCharge NUMERIC,
  Other STRING,
  COGP NUMERIC,
  COPP NUMERIC,
  COGT NUMERIC,
  COPT NUMERIC,
  COGD NUMERIC,
  COPD NUMERIC,
  ResidualFundUsed NUMERIC,
  NumberOfPartiesInvolved STRING,
  CheckCOGFeeEqualsTotal STRING,
  FinalDecision STRING,
  DocDate DATETIME,
  PickupAddress STRING,
  DeliveryAddress STRING,
  WebOrderCustomerRef STRING,
  DispatchDate DATETIME,
  LateComments STRING,
  ingestion_time TIMESTAMP,
  PRIMARY KEY (Id) NOT ENFORCED
)
PARTITION BY DATE(Date)
CLUSTER BY Id
OPTIONS(
  friendly_name="OnlineEnquiries_NEW_DataUploads_NzClaims",
  description="BigQuery table for oceania goku Silver - OnlineEnquiries_NEW_DataUploads_NzClaims",
  labels=[("datasource", "oceania_goku"), ("environment", "prod"), ("goog-terraform-provisioned", "true"), ("program", "dragonfly")]
);