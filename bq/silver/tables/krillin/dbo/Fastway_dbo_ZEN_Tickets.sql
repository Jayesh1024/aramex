DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_ZEN_Tickets`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_ZEN_Tickets`
(
  ZenDeskTicketId INT64 NOT NULL,
  LabelNo STRING,
  Subject STRING,
  CreatedDate DATETIME,
  CreatedTime STRING,
  TicketType INT64,
  Issue STRING,
  Solved BOOL,
  SysLastUpdatedUtc DATETIME,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(SysLastUpdatedUtc);