DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_invbtch`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_invbtch`
(
  BatchId FLOAT64,
  Date DATETIME,
  Time STRING,
  FromDate DATETIME,
  ToDate DATETIME,
  NumberOfInvoices FLOAT64,
  CountryCode INT64,
  Processing STRING,
  Info STRING,
  Released BOOL,
  IsOpen BYTES,
  LastExceptionNo FLOAT64,
  PricedAndPrinted BOOL,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(ingestion_time);