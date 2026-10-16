DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_HUB_CF`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_HUB_CF`
(
  Courier_HSK BYTES OPTIONS(description="Cryptographic hash key serving as the primary surrogate key for a unique courier identity."),
  RFCode STRING OPTIONS(description="Code of the regional depot or franchise, acting as part of the composite business key for the courier."),
  CourierNumber STRING OPTIONS(description="Natural operational identifier assigned to the courier/driver within their depot."),
  Loaded DATETIME OPTIONS(description="Timestamp when the unique courier identity was loaded into the data warehouse."),
  ProcessId INT64 OPTIONS(description="Background ETL or batch process execution ID."),
  RecordSource STRING OPTIONS(description="Source application or database module that first registered this distinct courier identity.")
)
PARTITION BY DATETIME_TRUNC(Loaded, MONTH)
CLUSTER BY CourierNumber;
