-- Miscellaneous.dtsx / Maintain KPIGroupDetails
-- SSIS: KRILLIN dbo.KPIGroupDet -> CUBE.FastwayDW dbo.KPIGroupDet
CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_KPIGroupDet` AS
SELECT
  *
FROM
  `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_KPIGroupDet`;