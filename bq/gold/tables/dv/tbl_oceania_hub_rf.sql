CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.dv_HUB_RF`
(
  FranchiseeCode_HSK BYTES OPTIONS(description="Hashed surrogate key uniquely identifying the Regional Franchisee depot entity."),
  FranchiseeCode STRING OPTIONS(description="Regional Franchisee (RF) depot terminal short-code identifier "),
  Loaded DATETIME OPTIONS(description="System timestamp recording when the hub record was ingested into the data warehouse."),
  ProcessId INT64 OPTIONS(description="Background ETL batch execution process job identifier."),
  RecordSource STRING OPTIONS(description="Primary source database table or system name originating the franchisee record.")
)
PARTITION BY DATE(Loaded)
CLUSTER BY FranchiseeCode;
