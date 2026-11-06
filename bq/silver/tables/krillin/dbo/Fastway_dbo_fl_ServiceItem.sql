DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_fl_ServiceItem`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_fl_ServiceItem`
(
  ServiceItemId INT64 NOT NULL,
  ServiceId INT64,
  CountryId INT64,
  Rf STRING,
  PriceList STRING,
  ProductId INT64,
  Description STRING,
  DisplayValue STRING,
  DisplayText STRING,
  DisplaySelected BOOL,
  Percentage FLOAT64,
  Price FLOAT64,
  PickupAmount FLOAT64,
  ServiceCommission FLOAT64,
  ReadOnly BOOL,
  DisplayForm BOOL,
  DisplaySummmary BOOL,
  ChargeLevel STRING,
  IsDefault BOOL,
  ServiceType INT64,
  TriggerPoint STRING,
  ChildServiceItemId INT64,
  RequirePhone BOOL,
  RequireEmail BOOL,
  RequirePhoneOrEmail BOOL,
  UpdatedOn DATETIME,
  UpdatedBy STRING,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(UpdatedOn);