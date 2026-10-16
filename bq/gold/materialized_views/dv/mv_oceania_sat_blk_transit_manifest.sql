DROP MATERIALIZED VIEW IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_BLKTransitManifest`;
CREATE MATERIALIZED VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_BLKTransitManifest`
AS
SELECT
    CountryId,
    TransitManifestId,
    OrderNumber,
    Location,
    Destination,
    TotalContainersLoaded,
    Status,
    DateOpened,
    DateInTransit,
    DateComplete,
    SendToTms,
    DateLastSentToTms,
    Carrier,
    CarrierRate,
    CostPerContainer,
    CostPerParcel,
    CarrierInvoiceNumber,
    TotalParcels,
    LEAPeriod,
    LegalJourneyHours,
    LegalJourneyMinutes,
    ScheduledDepartureTime,
    'BLK_TransitManifest' AS RecordSource
FROM `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_BLK_TransitManifest`;