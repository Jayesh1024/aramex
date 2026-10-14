-- Miscellaneous.dtsx / Maintain fl_PriceLists
-- SSIS: Fastway.dbo.fl_PriceLists -> CUBE.FastwayDW dbo.fl_PriceLists
CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_fl_PriceLists` AS
SELECT
  *
FROM
  `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_fl_PriceLists`;