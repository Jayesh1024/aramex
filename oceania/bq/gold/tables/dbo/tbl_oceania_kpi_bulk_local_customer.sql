CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.dbo_KPIBulkLocalCustomer`
(
  CustomerKey STRING OPTIONS(description="Primary unique alphanumeric business key mapping the customer account."),
  FMSCustomerId INT64 OPTIONS(description="Customer account identifier mapped within the central Freight Management System (FMS)."),
  CustomerName STRING OPTIONS(description="Official commercial or trading business name of the merchant account."),
  CountryCode INT64 OPTIONS(description="Standardized numeric country identifier key.")
)
CLUSTER BY CountryCode, CustomerKey, FMSCustomerId;
