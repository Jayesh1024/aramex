CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Dim_Invoice` AS 
SELECT  
	InvoiceNumber, Country, FranchiseeCode
FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_HUB_Invoice` inv