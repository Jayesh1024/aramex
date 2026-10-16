DROP MATERIALIZED VIEW IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_BLKContainerManifest`;
CREATE MATERIALIZED VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_BLKContainerManifest`
AS
SELECT
    ContainerManifestId,
    ContainerId,
    ContainerBarcode,
    Location,
    Destination,
    TotalParcels,
    Status,
    ActionDate,
    IsMixed,
    MixedUnknownDest,
    CurrentLocation,
    CountryCode,
    Sortation,
    SortationStatus,
    SortationOpen,
    SortationClosed,
    'BLK_ManifestID' AS RecordSource
FROM `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_BLK_ContainerManifest`
