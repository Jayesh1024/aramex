DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_BLKContainerManifestContents`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_BLKContainerManifestContents`
(
  ContainerManifestContents_HSK BYTES OPTIONS(description="Hashed surrogate key uniquely identifying the bulk container manifest content item."),
  ContainerManifestId INT64 OPTIONS(description="Unique bulk container manifest batch identifier."),
  LabelNo STRING OPTIONS(description="Unique physical barcode tracking label number printed on the parcel."),
  ScanDate DATETIME OPTIONS(description="Recorded operational timestamp when the parcel was scanned into the bulk container manifest."),
  ScanUserId INT64 OPTIONS(description="User ID or operator account number logging the container scan."),
  Destination STRING OPTIONS(description="Destination Regional Franchisee (RF) depot terminal code."),
  MixedManifestId INT64 OPTIONS(description="Identifier for mixed destination container manifests."),
  Weight FLOAT64 OPTIONS(description="Measured physical weight of the parcel piece in kilograms."),
  CF STRING OPTIONS(description="Courier Franchisee run or driver short-code handling the container assignment."),
  Loaded DATETIME OPTIONS(description="System timestamp recording when the manifest content record was ingested into the data warehouse."),
  ProcessId INT64 OPTIONS(description="Background ETL or batch execution process job identifier."),
  RecordSource STRING OPTIONS(description="Source database table or system name originating the manifest record.")
)
PARTITION BY DATE(ScanDate)
CLUSTER BY ContainerManifestId, LabelNo;
