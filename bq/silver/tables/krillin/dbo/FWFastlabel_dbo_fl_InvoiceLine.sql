DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.FWFastlabel_dbo_fl_InvoiceLine`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.FWFastlabel_dbo_fl_InvoiceLine`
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