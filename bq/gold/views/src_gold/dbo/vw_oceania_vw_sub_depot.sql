CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_vwSubDepot`
AS
SELECT DISTINCT
  CountryCode, DeedRF, SubDepotCode, LPAD(TRIM(cf_value), 3, '0') AS CF
FROM
  `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_TSS_PostCodeMaster`
CROSS JOIN UNNEST(SPLIT(CFDeliveryString, '-')) AS cf_value
WHERE
  (UPPER(SubDepotCode) NOT IN ('', 'HSD', 'KNX', 'SEA'))
  AND (TRIM(CFDeliveryString) != '')
  AND (DeedRF != '')
  AND (cf_value != '')
