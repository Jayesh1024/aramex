DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.FWFastlabel_rpt_dim_Customer`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.FWFastlabel_rpt_dim_Customer`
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