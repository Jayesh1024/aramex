CREATE OR REPLACE PROCEDURE `${PROJECT_ID}.${SP_DATASET_ID}.sp_load_Staging_BLK_ContainerManifest_Stg`(
)
BEGIN
  INSERT INTO `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_BLK_ContainerManifest_Stg`
  SELECT ContainerManifestId
        ,ContainerId
        ,ContainerBarcode
        ,Location
        ,Destination
        ,TotalParcels
        ,Status
        ,ActionDate
        ,CAST(IsMixed AS INT64) AS IsMixed
        ,CAST(MixedUnknownDest AS INT64) AS MixedUnknownDest
        ,CurrentLocation
        ,CountryCode
        ,CAST(Sortation AS INT64) AS Sortation
        ,SortationStatus
        ,SortationOpen
        ,SortationClosed
    FROM `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_BLK_ContainerManifest`
  ;

END;