-- NOTE: Original SQL Server view was UNION of Dim_Label and Dim_Label_History using SELECT *.
-- In BQ, these tables have mismatched schemas (39 vs 37 columns, incompatible types).
-- Align the underlying table schemas before enabling the UNION.
CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Dim_Label_All`
AS
SELECT * FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Dim_Label`