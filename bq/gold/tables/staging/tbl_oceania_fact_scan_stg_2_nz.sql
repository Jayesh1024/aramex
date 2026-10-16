CREATE OR REPLACE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_Fact_Scan_Stg2_NZ`
(
  LabelNo STRING,
  ScanDateTime DATETIME,
  ScanDate DATE,
  ScanType STRING,
  ScanStatus STRING,
  FranchiseeCode STRING,
  CourierNumber STRING,
  CountryName STRING,
  Latitude FLOAT64,
  Longitude FLOAT64
)
PARTITION BY ScanDate
CLUSTER BY CountryName, LabelNo, FranchiseeCode, CourierNumber;
