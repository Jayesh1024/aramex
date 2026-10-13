CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_goku_silver.OnlineEnquiries_NEW_dbo_payzone_regions`
(
  id INT64 NOT NULL,
  franchisee_code STRING,
  region_company_name STRING,
  region_company_phone STRING,
  region_address STRING,
  region_company_email STRING,
  secondary_franchisee_codes STRING,
  CountryId INT64,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(ingestion_time);