-- Miscellaneous.dtsx / Maintain KPI Tables
-- SSIS OLE DB Source: dbo.KPIPickupCutoffs (KRILLIN; SqlCommand with CAST CountryCode)
CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_KPIPickupCutoffs` AS
SELECT
  CAST(CountryCode AS INT64) AS CountryCode,
  RFCode,
  CutoffTime
FROM
  `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_KPIPickupCutoffs`;