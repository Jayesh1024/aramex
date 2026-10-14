CREATE OR REPLACE PROCEDURE `${PROJECT_ID}.${SP_DATASET_ID}.sp_load_Staging_STK_RFProducts_Stg`(
)
BEGIN
  INSERT INTO `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_STK_RFProducts_Stg`
  SELECT RFCode
        ,ProductId
        ,QtyOnHand
        ,QtyOnOrder
        ,DeliveryPrice
        ,PickupPrice
        ,CommisionPercentage
        ,CAST(IncludesGst AS INT64) AS IncludesGst
        ,FMSBookPrice
        ,ProductType
        ,SalesRepCommissionPercentage
        ,CAST(LocalPickup AS INT64) AS LocalPickup
        ,UpdatedOn
        ,UpdatedBy
    FROM `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_STK_RFProducts`
  ;

END;