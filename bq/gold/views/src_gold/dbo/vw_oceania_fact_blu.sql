CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Fact_Blu`
AS
SELECT        r.CountryCode, k.FranchiseeCode, k.CourierNumber, k.ScanDate, COUNT(DISTINCT k.LabelNo) AS NumofLabels
FROM            `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Fact_Scan` AS k INNER JOIN
                         `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Dim_RF` AS r ON k.FranchiseeCode = r.FranchiseeCode
WHERE        (UPPER(k.ScanStatus) IN ('BB1', 'BB2', 'BB3')) AND (r.CountryCode IN (1, 6))
GROUP BY r.CountryCode, k.FranchiseeCode, k.CourierNumber, k.ScanDate