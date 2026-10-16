CREATE OR REPLACE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_KPIRate`
(
  DateBOM DATETIME OPTIONS(description="Beginning of Month (BOM) operational calendar date timestamp identifying the KPI performance benchmark period."),
  Rate INT64 OPTIONS(description="Target compliance percentage or benchmark KPI rate threshold set for the operational period.")
)
PARTITION BY DATE(DateBOM)
CLUSTER BY Rate;
