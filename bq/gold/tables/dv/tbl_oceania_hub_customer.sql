DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_HUB_Customer`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_HUB_Customer`
(
  Customer_HSK BYTES OPTIONS(description="Hashed surrogate key uniquely identifying the customer account entity."),
  CustomerKey STRING OPTIONS(description="Primary alphanumeric business key identifying the customer account (e.g., WEL0300171, NEW0170239)."),
  Loaded DATETIME OPTIONS(description="System timestamp recording when the hub record was ingested into the data warehouse."),
  ProcessId INT64 OPTIONS(description="Background ETL batch execution process job identifier."),
  RecordSource STRING OPTIONS(description="Primary source database table or system name originating the customer record.")
)
PARTITION BY DATE(Loaded);
