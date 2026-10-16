DROP TABLE IF EXISTS `${PROJECT_ID}.${GOKU_SILVER_DATASET_ID}.OnlineEnquiries_NEW_dbo_payzone_regions`;
CREATE TABLE `${PROJECT_ID}.${GOKU_SILVER_DATASET_ID}.OnlineEnquiries_NEW_dbo_payzone_regions`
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