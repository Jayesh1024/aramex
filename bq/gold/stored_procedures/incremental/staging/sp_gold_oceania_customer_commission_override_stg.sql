CREATE OR REPLACE PROCEDURE `${PROJECT_ID}.${SP_DATASET_ID}.sp_load_Staging_CustomerCommissionOverride_Stg`(
)
BEGIN
  INSERT INTO `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_CustomerCommissionOverride_Stg`
  SELECT NmId
        ,RFCode
        ,Courier
        ,ProductId
        ,Percentage
        ,UpdatedOn
        ,UpdatedBy
  FROM `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_FMS_CustomerCommisionOverride`
  ;

END;