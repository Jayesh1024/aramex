-- Miscellaneous.dtsx / Maintain DLBS InvoiceHeader
-- SSIS: FWFastlabel.dbo.fl_DLBSInvoiceHeader -> CUBE.FastwayDW dbo.DLBSInvoiceHeader
CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_DLBSInvoiceHeader` AS
SELECT
  *
FROM
  `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.FWFastlabel_dbo_fl_DLBSInvoiceHeader`;