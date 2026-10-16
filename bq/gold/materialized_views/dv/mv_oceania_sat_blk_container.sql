DROP MATERIALIZED VIEW IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_BLKContainer`;
CREATE MATERIALIZED VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_BLKContainer`
AS
SELECT
    CountryId,
    ContainerId,
    ContainerBarcode,
    CurrentStatus,
    CurrentLocation,
    CurrentDestination,
    LastScanId,
    LastActionDate,
    LastActionUserId,
    'BLK_Container' AS RecordSource
FROM `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_BLK_Container`