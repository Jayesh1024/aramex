CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.working_FMS_InvoiceBooks_Stg`
(
  RFCode STRING NOT NULL,
  InvoiceNumber INT64 NOT NULL,
  ProductId INT64 NOT NULL,
  IssueOrReceipt STRING NOT NULL,
  Label STRING NOT NULL,
  CustomerId FLOAT64 NOT NULL,
  CourierId STRING NOT NULL,
  NMId INT64 NOT NULL
);
