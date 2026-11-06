CREATE OR REPLACE PROCEDURE `${PROJECT_ID}.${SP_DATASET_ID}.sp_load_Staging_Courier_Stg`(
)
BEGIN
  INSERT INTO `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_Courier_Stg`
SELECT
      c.RFCode,
      CourierNumber,
      Name,
      ShortName,
      CFName,
      Address1,
      Address2,
      Address3,
      Address4,
      EmailAddress,
      PhoneNumber,
      Mobile,
      CAST(BlackbayRouteId AS INT64) AS BlackbayRouteId,
      g.Description as CourierGroup,
      w.Description AS CFOwnershipModel,
      CAST(c.Inactive AS INT64) AS Inactive,
      ParcelConnectCFTerritory
  FROM `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_FMS_Courier` c
           left join `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_FMS_LookUpTableDetail` g ON c.RFCode = g.RFCode AND UPPER(HeaderCode) = 'GRP' AND c.CourierGroup = g.ItemCode
           left join `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_FMS_LookUpTableDetail` w ON UPPER(w.HeaderCode) = 'OWN' AND w.ItemCode = c.CFOwnershipModel AND c.NMid = w.NMid
  WHERE Inactive = FALSE;

END;
