DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_KPIBulkCustomer`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_KPIBulkCustomer`
(
  OESCustomerID INT64 OPTIONS(description="Unique customer account identifier mapped within the Order Entry System (OES)."),
  CountryCode INT64 OPTIONS(description="Standardized numeric country code context.")
)
CLUSTER BY OESCustomerID, CountryCode;
