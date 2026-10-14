-- Miscellaneous.dtsx / Maintain fl_CustomerZoneOverrides
-- SSIS: Fastway.dbo.fl_CustomerZoneOverrides -> CUBE.FastwayDW dbo.fl_CustomerZoneOverrides
CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_fl_CustomerZoneOverrides` AS
SELECT
  *
FROM
  `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_fl_CustomerZoneOverrides`;