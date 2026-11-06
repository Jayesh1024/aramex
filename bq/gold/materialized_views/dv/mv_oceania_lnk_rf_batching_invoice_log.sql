-- Materialized view backing RFBatchingInvoiceLog DAG final step (SELECT * FROM dv_LNK_RFBatchingInvoiceLog).
-- CTE mirrors the SELECT body of sp_load_Staging_RFBatchingInvoiceLog_Stg (MV definitions cannot CALL procedures).
DROP MATERIALIZED VIEW IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LNK_RFBatchingInvoiceLog`;
CREATE MATERIALIZED VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LNK_RFBatchingInvoiceLog`
OPTIONS (
  allow_non_incremental_definition = true,
  max_staleness = INTERVAL "30" MINUTE
) AS
  SELECT
    CAST(CountryCode AS INT64) AS CountryCode,
    CAST(BatchID AS INT64) AS BatchID,
    CAST(InvoiceNo AS INT64) AS InvoiceNo,
    FromRF,
    ToRF,
    CAST(Paid AS INT64) AS Paid,
    RemittedAmount,
    InvoiceDate
  FROM `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_FMS_RFBatchingInvoiceLog`
  WHERE InvoiceDate >= '2019-01-01'
