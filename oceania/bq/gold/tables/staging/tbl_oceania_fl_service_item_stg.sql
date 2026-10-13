CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.Staging_fl_ServiceItem_Stg`
(
  ServiceItemId INT64,
  ServiceId INT64,
  CountryId INT64,
  Rf STRING,
  PriceList STRING,
  ProductId INT64,
  Description STRING,
  DisplayValue STRING,
  DisplayText STRING,
  DisplaySelected INT64,
  Percentage FLOAT64,
  Price FLOAT64,
  PickupAmount FLOAT64,
  ServiceCommission FLOAT64,
  ReadOnly INT64,
  DisplayForm INT64,
  DisplaySummmary INT64,
  ChargeLevel STRING,
  IsDefault INT64,
  ServiceType INT64,
  TriggerPoint STRING
)
CLUSTER BY CountryId, Rf;
