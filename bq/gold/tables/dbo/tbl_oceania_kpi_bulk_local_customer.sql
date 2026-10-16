DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_KPIBulkLocalCustomer`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_KPIBulkLocalCustomer`
(
  CustomerKey STRING OPTIONS(description="Primary unique alphanumeric business key mapping the customer account."),
  FMSCustomerId INT64 OPTIONS(description="Customer account identifier mapped within the central Freight Management System (FMS)."),
  CustomerName STRING OPTIONS(description="Official commercial or trading business name of the merchant account."),
  CountryCode INT64 OPTIONS(description="Standardized numeric country identifier key.")
)
CLUSTER BY CountryCode, CustomerKey, FMSCustomerId;
