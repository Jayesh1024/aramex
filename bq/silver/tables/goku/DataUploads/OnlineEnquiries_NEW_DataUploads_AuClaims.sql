DROP TABLE IF EXISTS `${PROJECT_ID}.${GOKU_SILVER_DATASET_ID}.OnlineEnquiries_NEW_DataUploads_AuClaims`;
CREATE TABLE `${PROJECT_ID}.${GOKU_SILVER_DATASET_ID}.OnlineEnquiries_NEW_DataUploads_AuClaims`
(
  Id INT64 NOT NULL,
  ClaimId INT64,
  LabelNumber STRING,
  TypeOfClaim STRING,
  Status STRING,
  SenderSenderName STRING,
  PurchasingCustomerPurchasingCustomerName STRING,
  DateOfLoss DATETIME,
  DateOfCreation DATETIME,
  GoodsCommodities STRING,
  CauseAndFindings STRING,
  Indemnity STRING,
  TotalPaid NUMERIC,
  RemainingReserve NUMERIC,
  PaidClosedDate DATE,
  PickupDate DATETIME,
  PickupRegionalFranchisee STRING,
  PickupCourierFranchiseeIdCardNumber STRING,
  PickupCourierFranchiseeName STRING,
  PickupCourierFranchiseeBusinessName STRING,
  PickupCourierFranchiseeCode STRING,
  ActualDeliveryDate DATETIME,
  ExpectedDeliveryDate DATETIME,
  DeliveryRegionalFranchisee STRING,
  DeliveryCourierFranchiseeIdCardNumber STRING,
  DeliveryCourierFranchiseeName STRING,
  DeliveryCourierFranchiseeBusinessName STRING,
  DeliveryCourierFranchiseeCode STRING,
  ReceiverName STRING,
  DateDamageOrLossFirstDiscovered DATETIME,
  DateFirstReportedToAramex DATETIME,
  IsThereADamagedGoodsEndorsementForm STRING,
  AuthorityToLeave STRING,
  ingestion_time TIMESTAMP,
  PRIMARY KEY (Id) NOT ENFORCED
)
PARTITION BY DATE(DateOfCreation)
CLUSTER BY Id
OPTIONS(
  friendly_name="OnlineEnquiries_NEW_DataUploads_AuClaims",
  description="BigQuery table for oceania goku Silver - OnlineEnquiries_NEW_DataUploads_AuClaims",
  labels=[("datasource", "oceania_goku"), ("environment", "prod"), ("goog-terraform-provisioned", "true"), ("program", "dragonfly")]
);