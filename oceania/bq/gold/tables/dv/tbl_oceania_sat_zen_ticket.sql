CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.dv_SAT_ZEN_Ticket`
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
