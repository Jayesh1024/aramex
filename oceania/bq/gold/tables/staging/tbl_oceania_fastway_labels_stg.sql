CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.Staging_FastwayLabels_Stg`
(
  Labelno STRING,
  FranchiseeCode STRING,
  InvoiceNumber INT64,
  CountryCode INT64
)
CLUSTER BY CountryCode, Labelno, InvoiceNumber;
