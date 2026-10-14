CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.Staging_fl_InvoicePayment_Stg`
(
  InvoicePaymentId INT64,
  CountryId INT64,
  CustomerId INT64,
  InvoiceHeaderId INT64,
  JournalId INT64,
  Amount FLOAT64,
  UpdatedOn DATETIME,
  UpdatedBy STRING
)
PARTITION BY DATE(UpdatedOn)
CLUSTER BY CountryId, CustomerId;
