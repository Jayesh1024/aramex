CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_KPIExcludedDates` AS
SELECT
  CAST(Country as INT64) AS CountryCode,
  Franchise,
  Date,
  Comment
FROM `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_KPIExcludedDates`
