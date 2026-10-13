CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.Staging_FMS_InvoiceBooks_Stg`
(
  RFCode STRING,
  InvoiceNumber INT64,
  ProductId INT64,
  IssueOrReceipt STRING,
  Label STRING,
  CustomerId FLOAT64,
  CourierId STRING,
  NMId INT64
)
CLUSTER BY RFCode, InvoiceNumber, NMId;
