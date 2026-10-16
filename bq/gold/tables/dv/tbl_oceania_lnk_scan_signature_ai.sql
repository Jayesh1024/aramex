DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LNK_Scan_SignatureAI`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LNK_Scan_SignatureAI`
(
  TrackAndTraceId INT64 NOT NULL OPTIONS(description="Unique tracking and trace identifier linked to the signature AI validation record."),
  AILabel STRING OPTIONS(description="Automated classification label assigned by the signature AI evaluation model."),
  AIScore FLOAT64 OPTIONS(description="Calculated confidence score or probability metric produced by the AI signature analysis model."),
  AIVersion INT64 OPTIONS(description="Version identifier code of the AI model deployment used for validation."),
  UserLabel STRING OPTIONS(description="Manual or audited signature classification label (e.g., 'valid', 'invalid')."),
  ValidatedByUsername STRING OPTIONS(description="Official username of the operator or auditor who performed manual validation."),
  CourierNo STRING NOT NULL OPTIONS(description="Courier Franchisee run or driver number responsible for capturing the signature."),
  FranchiseeCode STRING NOT NULL OPTIONS(description="Regional Franchisee (RF) depot terminal code where the signature was processed."),
  ScanDate DATETIME NOT NULL OPTIONS(description="Recorded operational timestamp when the parcel scan and signature capture occurred."),
  LastUpdatedOn DATETIME NOT NULL OPTIONS(description="System timestamp recording when the AI validation metadata was last updated."),
  TrainingLabel STRING OPTIONS(description="Designated classification label used for model training dataset inclusion."),
  Loaded DATETIME OPTIONS(description="System timestamp recording when the record was ingested into the data warehouse."),
  ProcessId INT64 OPTIONS(description="Background ETL or batch process job execution identifier."),
  RecordSource STRING OPTIONS(description="Source database table or system name originating the signature AI record."),
  PRIMARY KEY (TrackAndTraceId) NOT ENFORCED
);
