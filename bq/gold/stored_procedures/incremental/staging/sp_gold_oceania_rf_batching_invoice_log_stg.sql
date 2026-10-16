CREATE OR REPLACE PROCEDURE `${PROJECT_ID}.${SP_DATASET_ID}.sp_load_Staging_RFBatchingInvoiceLog_Stg`(
)
BEGIN
  INSERT INTO `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_RFBatchingInvoiceLog_Stg`
  SELECT CAST(CountryCode AS INT64) AS CountryCode
        ,CAST(BatchID AS INT64) AS BatchID
        ,CAST(InvoiceNo AS INT64) AS InvoiceNo
        ,FromRF
        ,ToRF
        ,CAST(Paid AS INT64) AS Paid
        ,RemittedAmount
        ,InvoiceDate
    FROM `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_FMS_RFBatchingInvoiceLog`
  WHERE InvoiceDate >= '2019-01-01'
  ;

END;