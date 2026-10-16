-- Miscellaneous.dtsx / Maintain fl_CustomerZoneOverrideHeader
-- SSIS: Fastway.dbo.fl_CustomerZoneOverrideHeader -> CUBE.FastwayDW dbo.fl_CustomerZoneOverrideHeader
CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_fl_CustomerZoneOverrideHeader` AS
SELECT
  *
FROM
  `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_fl_CustomerZoneOverrideHeader`;