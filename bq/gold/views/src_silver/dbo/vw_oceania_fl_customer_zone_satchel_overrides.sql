-- Miscellaneous.dtsx / Maintain fl_CustomerZoneSatchelOverrides
-- SSIS: Fastway.dbo.fl_CustomerZoneSatchelOverrides -> CUBE.FastwayDW dbo.fl_CustomerZoneSatchelOverrides
CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_fl_CustomerZoneSatchelOverrides` AS
SELECT
  *
FROM
  `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_fl_CustomerZoneSatchelOverrides`;