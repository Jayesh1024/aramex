-- Miscellaneous.dtsx / Maintain TSSDetail
-- SSIS: Fastway.dbo.tssdetail -> CUBE.FastwayDW dbo.Tssdetail (target casing in SSIS)
CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Tssdetail` AS
SELECT
  *
FROM
  `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_tssdetail`;