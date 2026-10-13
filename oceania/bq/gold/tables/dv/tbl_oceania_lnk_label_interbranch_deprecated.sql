CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.dv_LNK_Label_Interbranch_Deprecated`
(
  Label_InterBranch_HSK BYTES NOT NULL,
  LabelNo_HSK BYTES NOT NULL,
  Country STRING NOT NULL,
  LabelNo STRING NOT NULL,
  InvoiceFromRF STRING NOT NULL,
  InvoiceToRF STRING NOT NULL,
  BatchId INT64 NOT NULL,
  Loaded DATETIME NOT NULL,
  ProcessId INT64 NOT NULL,
  RecordSource STRING NOT NULL,
  RecordSourceId INT64,
  PRIMARY KEY (Label_InterBranch_HSK) NOT ENFORCED
);
