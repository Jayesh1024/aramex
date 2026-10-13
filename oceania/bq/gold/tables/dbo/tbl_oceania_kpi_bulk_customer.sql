CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.dbo_KPIBulkCustomer`
(
  OESCustomerID INT64 OPTIONS(description="Unique customer account identifier mapped within the Order Entry System (OES)."),
  CountryCode INT64 OPTIONS(description="Standardized numeric country code context.")
)
CLUSTER BY OESCustomerID, CountryCode;
