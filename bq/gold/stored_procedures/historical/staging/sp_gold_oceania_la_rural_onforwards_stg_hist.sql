CREATE OR REPLACE PROCEDURE `${PROJECT_ID}.${SP_DATASET_ID}.sp_load_Staging_LA_RuralOnforwards_Stg_Hist`(
)
BEGIN
  INSERT INTO `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_LA_RuralOnforwards_Stg`
  SELECT  Country
        ,RF
        ,Courier
        ,Label
        ,CAST(Date AS DATETIME) AS Date
        ,Time
        ,Onforwards
        ,FileId
    FROM `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_LA_RuralOnforwards`
  ORDER BY Country, RF,Courier,Label,Date,Time
  ;

END