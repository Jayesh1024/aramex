DROP MATERIALIZED VIEW IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_BLKTransitManifestContents`;
CREATE MATERIALIZED VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_BLKTransitManifestContents`
AS
SELECT
    TransitManifestId,
    ContainerManifestId,
    ContainerManiSequenceNo,
    'BLK_TransitContents' AS RecordSource
FROM
    `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_BLK_TransitManifestContents`;