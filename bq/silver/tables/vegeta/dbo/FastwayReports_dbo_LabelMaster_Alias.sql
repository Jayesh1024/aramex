DROP TABLE IF EXISTS `${PROJECT_ID}.${VEGETA_SILVER_DATASET_ID}.FastwayReports_dbo_LabelMaster_Alias`;
CREATE TABLE `${PROJECT_ID}.${VEGETA_SILVER_DATASET_ID}.FastwayReports_dbo_LabelMaster_Alias`
(
  OriginalLabelNo STRING NOT NULL,
  ChildLabelNo STRING NOT NULL,
  CreateDateUTC DATETIME NOT NULL,
  CustomerId INT64,
  CarrierId INT64,
  ingestion_time TIMESTAMP
)
DEFAULT COLLATE ''
CLUSTER BY OriginalLabelNo, ChildLabelNo;