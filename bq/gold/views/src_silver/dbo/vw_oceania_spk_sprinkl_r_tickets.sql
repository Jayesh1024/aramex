-- Miscellaneous.dtsx / Maintain SPK_SprinklRTickets
-- SSIS: KRILLIN dbo.SPK_SprinklRTickets -> CUBE.FastwayDW dbo.SPK_SprinklRTickets
CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_SPK_SprinklRTickets` AS
SELECT
  *
FROM
  `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_SPK_SprinklRTickets`;