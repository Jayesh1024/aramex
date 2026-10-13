CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.Fastway_dbo_ZEN_Tickets`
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