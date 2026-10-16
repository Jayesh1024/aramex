DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_HUB_RF`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_HUB_RF`
(
  FranchiseeCode_HSK BYTES OPTIONS(description="Hashed surrogate key uniquely identifying the Regional Franchisee depot entity."),
  FranchiseeCode STRING OPTIONS(description="Regional Franchisee (RF) depot terminal short-code identifier "),
  Loaded DATETIME OPTIONS(description="System timestamp recording when the hub record was ingested into the data warehouse."),
  ProcessId INT64 OPTIONS(description="Background ETL batch execution process job identifier."),
  RecordSource STRING OPTIONS(description="Primary source database table or system name originating the franchisee record.")
)
PARTITION BY DATE(Loaded)
CLUSTER BY FranchiseeCode;
