CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Fact_Scan_Recent`
AS
SELECT 
      LabelNo, 
      ScanDate as ScanDateTime, CAST(ScanDate AS DATE) as ScanDate,
      ScanType,ScanStatus,
      FranchiseeCode,CourierNumber,CountryName, RecordSourceId,
      Latitude,Longitude,TrackAndTraceID
FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LNK_Scan` 
WHERE  ScanDate >= DATE_SUB(CURRENT_DATE(), INTERVAL 60 MONTH)