CREATE OR REPLACE PROCEDURE `${PROJECT_ID}.${SP_DATASET_ID}.sp_load_Staging_HDManifests_Stg`(
  NextID INT64
)
BEGIN
  INSERT INTO `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_HDManifests_Stg`
  SELECT 
      ManifestId,
      ConDate,
      LabelNo,
      SendAdd1, SendAdd2, SendAdd3, SendAdd4, SendAdd5, SendAdd6,
      RecAdd1, RecAdd2, RecAdd3, RecAdd4, RecAdd5, RecAdd6,
      ClientId,
      CollectionPostCode, CollectionCountryCode,
      DeliveryPostCode, DeliveryCountryCode,
      CustomerID,
      DeliveryRF,
      CollectionRF,
      CountryCode,
      Quantity,
      Weight,
      Width,
      Length,
      Height,
      DateInserted,
      RecordId,
      UniqueParcelIdentifier
  FROM `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_HDManifests` 
  WHERE RecordId >= NextID
  ;

END;