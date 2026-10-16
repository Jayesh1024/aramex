DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LNK_Scan_Signature`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LNK_Scan_Signature`
(
  Scan_HSK BYTES OPTIONS(description="Hashed surrogate key uniquely identifying the scan event."),
  TrackAndTraceID INT64 OPTIONS(description="Unique tracking and trace identifier associated with the scan signature."),
  Signature STRING OPTIONS(description="Encoded digital signature coordinate vector or compressed byte payload captured upon delivery.")
)
CLUSTER BY Signature;
