-- Miscellaneous.dtsx / Maintain DLS InvoiceRFHeader
-- SSIS: KRILLIN dbo.DLS_InvoiceRFHeader -> CUBE.FastwayDW dbo.DLS_InvoiceRFHeader
CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_DLS_InvoiceRFHeader` AS
SELECT
  *
FROM
  `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_DLS_InvoiceRFHeader`;