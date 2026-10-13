CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.dv_HUB_CF_2`
(
  Courier_HSK BYTES NOT NULL,
  RFCode STRING NOT NULL,
  CourierNumber STRING NOT NULL,
  Loaded DATETIME NOT NULL,
  ProcessId INT64 NOT NULL,
  RecordSource STRING NOT NULL,
  PRIMARY KEY (Courier_HSK) NOT ENFORCED
);
