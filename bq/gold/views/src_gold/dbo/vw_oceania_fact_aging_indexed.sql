CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Fact_Aging_Indexed`
AS
  SELECT
  k.FirstScanDate,
  k.LabelNo,
  k.LastScanDate,
  k.LastScanRF,
  k.LastScanCF,
  k.LastScanType,
  k.LastScanStatus,
  k.FirstReceivedDate,
  k.FirstReceivedRF,
  k.FirstReceivedCF,
  k.FirstDepartedDate,
  k.FirstDepartedRF,
  k.LastDepartedDate,
  k.LastDepartedRF,
  k.FirstArrivedDate,
  k.FirstArrivedRF,
  k.LastArrivedDate,
  k.LastArrivedRF,
  k.LastOutDate,
  k.LastOutRF,
  k.LastOutCF,
  k.LastSortedScanStatus,
  k.FirstStopDate,
  r.CountryCode,
  r.FranchiseeCode,
  LEFT(k.LabelNo, 1) AS LabelPrefix1,
  LEFT(k.LabelNo, 2) AS LabelPrefix2
FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Fact_Scan_KPI` AS k
INNER JOIN `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_IndexedViewDateRangeLimit` AS fc
  ON k.FirstScanDate >= fc.DateLimit2
  AND k.FirstReceivedDate >= fc.DateLimit2
  AND fc.TargetName = 'Fact_Aging_Indexed'
INNER JOIN `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_RF` AS r
  ON k.FirstReceivedRF = r.FranchiseeCode
  AND r.IsCurrent = 1
WHERE
  (k.FirstStopDate IS NULL)