-- Miscellaneous.dtsx / Maintain KPI Tables (source extract for KPIMatrix sync)
-- SSIS OLE DB Source: dbo.NonLocalKPIMatrix WHERE Prefix = '' (KRILLIN)
CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_NonLocalKPIMatrix` AS
SELECT
  CountryCode,
  PickupFranchise,
  DeliveryFranchise,
  CAST(Days AS INT64) AS Days,
  EconomyDays,
  PriorityDays
FROM
  `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_NonLocalKPIMatrix`
WHERE
  IFNULL(Prefix, '') = '';