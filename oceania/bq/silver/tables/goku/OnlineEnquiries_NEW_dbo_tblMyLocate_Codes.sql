CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_goku_silver.OnlineEnquiries_NEW_dbo_tblMyLocate_Codes`
(
  ID INT64 NOT NULL,
  MyLocate_Code STRING,
  CreatedDateUTC DATETIME,
  Used BOOL,
  MyLocate_Code_SATO STRING,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(CreatedDateUTC);