CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_fl_ServiceItem_ForLoad` AS
SELECT 
  CountryId, 
  ProductId, 
  ServiceItemId, 
  DisplayText, 
  Description
FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_fl_ServiceItem_Stg`

UNION ALL

SELECT 
  r.CountryId, 
  r.ProductId, 
  r.ServiceItemId, 
  r.DisplayText, 
  r.Description
FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_fl_ServiceItem_Recovered` AS r
WHERE NOT EXISTS (
  SELECT 1
  FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_fl_ServiceItem_Stg` AS s
  WHERE s.CountryId     = r.CountryId
    AND s.ProductId     = r.ProductId
    AND s.ServiceItemId = r.ServiceItemId
);