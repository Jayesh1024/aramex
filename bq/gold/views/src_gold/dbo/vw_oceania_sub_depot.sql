CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_SubDepot`
AS
SELECT DISTINCT
  CountryCode, DeedRF, SubDepotCode, LPAD(TRIM(value), 3, '0') AS CF
FROM
  `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_TSS_PostCodeMaster`
CROSS JOIN UNNEST(SPLIT(CFDeliveryString, '-')) AS value
WHERE (DeedRF != '') AND (SubDepotCode != '') AND (value != '')
