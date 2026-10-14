CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.Staging_LoadLog_BKUP`
(
  ID STRING DEFAULT GENERATE_UUID() NOT NULL,
  Component STRING NOT NULL,
  ProcessID INT64 NOT NULL,
  Started DATETIME NOT NULL,
  Ended DATETIME,
  Result STRING,
  ErrorMessage STRING,
  Inserted INT64,
  Updated INT64,
  Errors INT64
);
