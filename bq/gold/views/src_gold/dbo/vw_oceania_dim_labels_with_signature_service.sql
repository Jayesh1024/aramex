CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Dim_Labels_With_SignatureService`
	AS 
	
SELECT LabelNo, 1 AS IsSignatureService
FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_HUB_Signature_Labels`