CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_fl_Service`
(
  ServiceId INT64 NOT NULL,
  CountryId INT64 NOT NULL,
  Code STRING NOT NULL,
  Name STRING NOT NULL,
  Description STRING NOT NULL,
  Binding STRING NOT NULL,
  BindingInvalid STRING NOT NULL,
  ControlType STRING NOT NULL,
  Disabled BOOL NOT NULL,
  VisibleFMS BOOL NOT NULL,
  DisplayOrder INT64 NOT NULL,
  ExcludeOnSignUp BOOL,
  Mandatory BOOL,
  DomOrIntOrBoth STRING NOT NULL,
  CannotBeCustomerExcluded BOOL NOT NULL,
  CannotBePricelistDeleted BOOL NOT NULL,
  ingestion_time TIMESTAMP,
  PRIMARY KEY (ServiceId) NOT ENFORCED
)
CLUSTER BY ServiceId
OPTIONS(
  friendly_name="Fastway_dbo_fl_Service",
  description="BigQuery table for oceania krillin Silver - Fastway_dbo_fl_Service",
  labels=[("datasource", "oceania_krillin"), ("environment", "prod"), ("goog-terraform-provisioned", "true"), ("program", "dragonfly")]
);