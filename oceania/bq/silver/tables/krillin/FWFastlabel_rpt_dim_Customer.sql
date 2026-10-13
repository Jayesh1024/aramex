CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.FWFastlabel_rpt_dim_Customer`
(
  CustomerKey INT64 NOT NULL,
  CountryId INT64,
  CustomerId INT64,
  BusinessName STRING,
  StreetAddress1 STRING,
  StreetAddress2 STRING,
  StreetAddress3 STRING,
  StreetIsPostalAddress BOOL,
  PostalAddress1 STRING,
  PostalAddress2 STRING,
  PostalAddress3 STRING,
  PhoneNumber STRING,
  Mobile STRING,
  EmailAddress STRING,
  OfficeDispatchFirstName STRING,
  OfficeDispatchLastName STRING,
  PostCodeStreet STRING,
  PostCodePostal STRING,
  Latitude NUMERIC,
  Longitude NUMERIC,
  StartDate DATETIME,
  EndDate DATETIME,
  Active BOOL,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(StartDate);