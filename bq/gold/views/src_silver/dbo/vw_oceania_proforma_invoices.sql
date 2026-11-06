-- Miscellaneous.dtsx / Maintain ProformaInvoice
-- SSIS: KRILLIN dbo.ProformaInvoices -> CUBE.FastwayDW dbo.ProformaInvoices
CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_ProformaInvoices` AS
SELECT
  *
FROM
  `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_ProformaInvoices`;