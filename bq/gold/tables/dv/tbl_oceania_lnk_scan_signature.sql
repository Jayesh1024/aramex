CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.dv_LNK_Scan_Signature`
(
  Scan_HSK BYTES OPTIONS(description="Hashed surrogate key uniquely identifying the scan event."),
  TrackAndTraceID INT64 OPTIONS(description="Unique tracking and trace identifier associated with the scan signature."),
  Signature STRING OPTIONS(description="Encoded digital signature coordinate vector or compressed byte payload captured upon delivery.")
)
CLUSTER BY Signature;
