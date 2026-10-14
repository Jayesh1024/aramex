-- Miscellaneous.dtsx / Maintain fl_PriceZones (loads fl_PriceListZones)
-- SSIS: Fastway.dbo.fl_PriceListZones -> CUBE.FastwayDW dbo.fl_PriceListZones
CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_fl_PriceListZones` AS
SELECT
  *
FROM
  `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_fl_PriceListZones`;