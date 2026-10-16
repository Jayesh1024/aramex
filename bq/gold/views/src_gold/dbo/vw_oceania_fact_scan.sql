CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Fact_Scan`
AS
SELECT 
      LabelNo,
	  ScanDate as ScanDateTime, CAST(ScanDate AS DATE) as ScanDate,
	  ScanType,ScanStatus,
	  FranchiseeCode,CourierNumber,CountryName,
	  Latitude,Longitude
FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LNK_Scan` 
--where ScanDate between '2019-05-22' and '2019-05-25'