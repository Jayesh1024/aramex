CREATE OR REPLACE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_FastwayLabels_Stg`
(
  Labelno STRING,
  FranchiseeCode STRING,
  InvoiceNumber INT64,
  CountryCode INT64
)
CLUSTER BY CountryCode, Labelno, InvoiceNumber;
