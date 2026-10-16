CREATE OR REPLACE PROCEDURE `${PROJECT_ID}.${SP_DATASET_ID}.sp_load_Staging_fl_InvoicePayment_Stg`(
  FromDate DATETIME
)
BEGIN
  INSERT INTO `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_fl_InvoicePayment_Stg`
  /*
    Invoices are read with a >= EnteredDate rather than >
    meaning some invoices already in FastwayDW are re-read
    by this query. these duplicates are removed later
  */
  SELECT 
         InvoicePaymentId
        ,CountryId
        ,CustomerId
        ,InvoiceHeaderId
        ,JournalId
        ,CAST(Amount AS NUMERIC) AS Amount
        ,UpdatedOn
        ,UpdatedBy
    FROM `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.FWFastlabel_dbo_fl_InvoicePayment`
  WHERE UpdatedOn >= FromDate
    AND CountryId IN(1,6)
  ;

END;