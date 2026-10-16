CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LNK_Scan_By_LabelNo` AS
  /*
	SELECT * FROM (
	select * from `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LNK_Scan_2018`
	union all
	select * from `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LNK_Scan`
  ) s 
  */
  SELECT * FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LNK_Scan`
  WHERE ScanDate > '2020-10-31'