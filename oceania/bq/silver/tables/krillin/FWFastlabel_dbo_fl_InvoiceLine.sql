CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.FWFastlabel_dbo_fl_InvoiceLine`
(
  InvoiceHeaderId INT64,
  InvoiceLineId INT64 NOT NULL,
  ProductId INT64,
  Quantity INT64,
  Price FLOAT64,
  Tax FLOAT64,
  Total FLOAT64,
  ParentInvoiceHeaderId INT64,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(ingestion_time);