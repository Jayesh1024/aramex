CREATE OR REPLACE PROCEDURE `${PROJECT_ID}.${SP_DATASET_ID}.sp_load_Staging_API_Temando_RequestLabel_Stg`(
  LastID INT64
)
BEGIN
  INSERT INTO `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_API_Temando_RequestLabel_Stg`
  SELECT
      globalRequestID,  createDateLocal, createDateUTC, requestID, readyDate,
      originCountry, originContactName, originCompany, originStreet, originSuburb, originState, originPostcode, originPhone1, originPhone2, originFax, originEmail, originRF,
      destinationContactName, destinationCompany, destinationStreet, destinationSuburb, destinationState, destinationPostcode, destinationFax, destinationEmail, destinationRF,
      specialInstructions, parcelWeight, parcelLength, parcelWidth, parcelHeight, parcelDescriptioN, Label_Colour, Label_Type, result_LabelNumber, CAST(result_Cost AS NUMERIC) AS result_Cost
  FROM `${PROJECT_ID}.${GOKU_SILVER_DATASET_ID}.OnlineEnquiries_NEW_dbo_API_Temando_RequestLabel`
  WHERE globalRequestID > LastID
  ;

END;