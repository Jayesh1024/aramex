DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_ZEN_Ticket`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_ZEN_Ticket`
(
  ZenTicket_HSK BYTES,
  ZenDeskTicketId INT64,
  LabelNo STRING,
  Subject STRING,
  CreatedDate DATETIME,
  CreatedTime STRING,
  TicketType INT64,
  Issue STRING,
  Solved INT64,
  Loaded DATETIME,
  ProcessId INT64,
  RecordSource STRING,
  SysLastUpdatedUtc DATETIME
)
PARTITION BY DATE(CreatedDate)
CLUSTER BY ZenDeskTicketId;
