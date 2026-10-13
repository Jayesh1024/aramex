CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.working_Missing_DScans`
(
  LabelNo STRING NOT NULL,
  CountryCode INT64 NOT NULL,
  ScanDateTime DATETIME NOT NULL,
  ScanType STRING NOT NULL,
  ScanStatus STRING NOT NULL,
  FranchiseeCode STRING NOT NULL,
  CourierNumber STRING NOT NULL,
  ScanDate DATETIME NOT NULL,
  CreatedOn DATETIME NOT NULL,
  FromRf STRING NOT NULL,
  FromCf STRING NOT NULL,
  ToRf STRING NOT NULL,
  ToCf STRING NOT NULL,
  ToLocality STRING NOT NULL,
  ToPostalCode STRING NOT NULL,
  RealisedDate DATETIME,
  Zone STRING NOT NULL,
  CustomerId INT64 NOT NULL
);
