CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_STK_RFProducts`
(
  RFCode STRING NOT NULL,
  ProductId INT64 NOT NULL,
  QtyOnHand INT64,
  QtyOnOrder INT64,
  DeliveryPrice FLOAT64,
  PickupPrice FLOAT64,
  CommisionPercentage FLOAT64,
  IncludesGst BOOL,
  FMSBookPrice FLOAT64,
  ProductType STRING,
  SalesRepCommissionPercentage FLOAT64,
  LocalPickup BOOL,
  UpdatedOn DATETIME,
  UpdatedBy STRING,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(UpdatedOn);