DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_SPK_SprinklRTickets`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_SPK_SprinklRTickets`
(
  spkTicketId INT64 NOT NULL,
  LabelNo STRING,
  Subject STRING,
  CreatedDate DATETIME,
  CreatedTime STRING,
  TicketType INT64,
  Issue STRING,
  Solved BOOL,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(CreatedDate);