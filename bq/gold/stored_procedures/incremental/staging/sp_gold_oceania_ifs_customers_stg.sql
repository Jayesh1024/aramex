CREATE OR REPLACE PROCEDURE `${PROJECT_ID}.${SP_DATASET_ID}.sp_load_Staging_IFSCustomers_Stg`(
)
BEGIN
  INSERT INTO `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_IFSCustomers_Stg`
  SELECT
      CountryCode, RFCode, 
      IFSCustomerCode, CustomerType, Name, 
      Address1, Address2, Address3, 
      LastOrderNumber, CAST(Disabled AS INT64) AS Disabled
  FROM `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_IFSCustomers`
  ;

END;