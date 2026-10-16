DROP TABLE IF EXISTS `${PROJECT_ID}.${GOKU_SILVER_DATASET_ID}.OnlineEnquiries_NEW_dbo_tblOnlineEnquiry_RP_Parcels`;
CREATE TABLE `${PROJECT_ID}.${GOKU_SILVER_DATASET_ID}.OnlineEnquiries_NEW_dbo_tblOnlineEnquiry_RP_Parcels`
(
  id INT64 NOT NULL,
  rpid INT64,
  parcel_weight INT64,
  parcel_id INT64,
  label_colour STRING,
  num_excess_labels INT64,
  num_receiverpays_labels INT64,
  label_number STRING,
  create_date_utc DATETIME,
  num_rural_labels INT64,
  rural_label_numbers STRING,
  label_cost NUMERIC,
  rural_label_cost NUMERIC,
  excess_label_cost NUMERIC,
  receiverpays_label_cost NUMERIC,
  parcel_height INT64,
  parcel_width INT64,
  parcel_length INT64,
  is_cancelled BOOL,
  isPickedUp BOOL,
  PickedUpDateImportedFromTT DATETIME,
  isScanned BOOL,
  FirstScanDate DATETIME,
  ingestion_time TIMESTAMP
)
PARTITION BY DATETIME_TRUNC(create_date_utc, MONTH);