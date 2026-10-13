CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.dv_HUB_ZEN_Ticket`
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
