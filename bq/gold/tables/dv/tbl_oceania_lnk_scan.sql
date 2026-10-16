DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LNK_Scan`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LNK_Scan`
(
  Scan_HSK BYTES OPTIONS(description="Hashed surrogate key uniquely identifying the scan event."),
  FranchiseeCode_HSK BYTES OPTIONS(description="Hashed surrogate key representing the Regional Franchisee depot code."),
  Courier_HSK BYTES OPTIONS(description="Hashed surrogate key representing the Courier Franchisee driver run."),
  LabelNo_HSK BYTES OPTIONS(description="Hashed surrogate key representing the physical tracking parcel label number."),
  Location_HSK BYTES OPTIONS(description="Hashed surrogate key representing the geographic GPS location coordinates."),
  ScanStatus_HSK BYTES OPTIONS(description="Hashed surrogate key representing the operational scan status code."),
  FranchiseeCode STRING OPTIONS(description="Regional Franchisee (RF) depot short-code associated with the scan."),
  CourierNumber STRING OPTIONS(description="Courier Franchisee run or driver route identifier number."),
  LabelNo STRING OPTIONS(description="Unique physical barcode tracking label number printed on the parcel."),
  Latitude FLOAT64 OPTIONS(description="Geographic latitude coordinate logged during the handheld scan event."),
  Longitude FLOAT64 OPTIONS(description="Geographic longitude coordinate logged during the handheld scan event."),
  ScanStatus STRING OPTIONS(description="Operational barcode status code logged at the scan event (e.g., 'YES', 'ONB')."),
  CountryName STRING OPTIONS(description="Official localized country name context."),
  ScanDate DATETIME OPTIONS(description="Recorded operational timestamp when the parcel scan event occurred."),
  ScanType STRING OPTIONS(description="Functional scan classification type (e.g., 'D' for Delivery, 'P' for Pickup)."),
  Loaded DATETIME OPTIONS(description="System timestamp recording when the scan event was ingested into the data warehouse."),
  ProcessId INT64 OPTIONS(description="Background ETL batch execution process job identifier."),
  RecordSource STRING OPTIONS(description="Primary source database table or system name originating the scan."),
  RecordSourceId INT64 OPTIONS(description="Primary surrogate key or record identifier in the source system table."),
  TrackAndTraceID INT64 OPTIONS(description="Unique tracking and trace event identifier referencing the scan."),
  iLocate STRING OPTIONS(description="Internal handheld GPS device tracking reference or metadata key."),
  UploadDate DATE OPTIONS(description="Calendar date when the handheld scanner device uploaded the scan payload."),
  ProductId INT64 OPTIONS(description="Unique logistics product service classification code.")
)
PARTITION BY DATE(ScanDate)
CLUSTER BY TrackAndTraceID, FranchiseeCode;
