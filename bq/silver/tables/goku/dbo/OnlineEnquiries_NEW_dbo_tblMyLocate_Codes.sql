CREATE OR REPLACE TABLE `${PROJECT_ID}.${GOKU_SILVER_DATASET_ID}.OnlineEnquiries_NEW_dbo_tblMyLocate_Codes`
(
  ID INT64 NOT NULL,
  MyLocate_Code STRING,
  CreatedDateUTC DATETIME,
  Used BOOL,
  MyLocate_Code_SATO STRING,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(CreatedDateUTC);