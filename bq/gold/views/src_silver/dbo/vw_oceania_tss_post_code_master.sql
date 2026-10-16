-- Miscellaneous.dtsx / Maintain Postcodes
-- SSIS: Fastway.dbo.TSS_PostCodeMaster (WHERE ISNULL(Suburb,'') != '') -> CUBE.FastwayDW dbo.TSS_PostCodeMaster
CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_TSS_PostCodeMaster` AS
SELECT
  *
FROM
  `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_TSS_PostCodeMaster`
WHERE
  IFNULL(TRIM(CAST(Suburb AS STRING)), '') != '';