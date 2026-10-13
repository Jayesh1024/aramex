CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_vegeta_silver.FastwayReports_dbo_LabelMaster`
(
  LabelNo STRING,
  CountryCode INT64,
  Electronic_CustomerType STRING,
  Electronic_CustomerID STRING,
  Electronic_Reference STRING,
  FastLabel_ConsignmentID INT64,
  FastLabel_DestinationRF STRING,
  Distribution_Date DATETIME,
  Distribution_FranchiseeCode STRING,
  KPI_PickupOK BOOL,
  KPI_DeliveryOK BOOL,
  KPI_LatePickup BOOL,
  KPI_LateDelivery BOOL,
  KPI_DelRF STRING,
  KPI_PicRF STRING,
  FMSCustomerID INT64,
  FMSRfID STRING,
  OES_CustomerId INT64,
  KPI_ExpectedDelivery DATETIME,
  KPI_ExceptionScan STRING,
  PrintedOn DATETIME,
  EbayClickCollect STRING,
  HasSubscriptions BOOL,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(ingestion_time);