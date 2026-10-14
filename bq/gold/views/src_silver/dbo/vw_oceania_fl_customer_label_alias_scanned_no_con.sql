-- Miscellaneous.dtsx / Maintain fl_CustomerLabelAliasScannedNoCon
-- SSIS: FWFastlabel.dbo.fl_CustomerLabelAliasScannedNoCon -> CUBE.FastwayDW dbo.fl_CustomerLabelAliasScannedNoCon
CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_fl_CustomerLabelAliasScannedNoCon` AS
SELECT
  *
FROM
  `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.FWFastlabel_dbo_fl_CustomerLabelAliasScannedNoCon`;