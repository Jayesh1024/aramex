-- Miscellaneous.dtsx / Maintain KPIGroupHeads
-- SSIS: KRILLIN dbo.KPIGroupHead -> CUBE.FastwayDW dbo.KPIGroupHead
CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_KPIGroupHead` AS
SELECT
  *
FROM
  `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_KPIGroupHead`;