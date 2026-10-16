CREATE OR REPLACE PROCEDURE `${PROJECT_ID}.${SP_DATASET_ID}.sp_load_Staging_payzone_regions_Stg`(
  p_LastValue DATETIME
)
BEGIN
  IF p_LastValue IS NULL THEN
    RAISE USING MESSAGE = 'p_LastValue is required (populate from get_last_value in Airflow)';
  END IF;

  INSERT INTO `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_payzone_regions_Stg`
  SELECT Src.id
          ,Src.franchisee_code
          ,Src.region_company_name
          ,Src.region_company_phone
          ,Src.region_address
          ,Src.region_company_email
          ,Src.secondary_franchisee_codes
          ,Src.CountryId
          ,CAST(Src.ingestion_time AS DATETIME) AS ingestion_time
      FROM `${PROJECT_ID}.${GOKU_SILVER_DATASET_ID}.OnlineEnquiries_NEW_dbo_payzone_regions` AS Src
     WHERE Src.ingestion_time IS NOT NULL
       AND CAST(Src.ingestion_time AS DATETIME) > p_LastValue;

END;
