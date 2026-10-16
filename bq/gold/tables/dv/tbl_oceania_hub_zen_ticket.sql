CREATE OR REPLACE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_HUB_ZEN_Ticket`
(
  ZenTicket_HSK BYTES,
  LabelNo STRING,
  ZenDeskTicketId INT64,
  Loaded DATETIME,
  ProcessId INT64,
  RecordSource STRING
)
PARTITION BY DATE(Loaded)
CLUSTER BY LabelNo, ZenDeskTicketId;
