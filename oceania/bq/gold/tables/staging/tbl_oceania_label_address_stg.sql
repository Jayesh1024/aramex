CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.Staging_Label_Address_Stg`
(
  LabelNo STRING,
  Address_HSK BYTES,
  AddressLine1 STRING,
  AddressLine2 STRING,
  Town STRING,
  State STRING,
  Postcode STRING,
  CountryCode INT64,
  CountryName STRING,
  FromTo STRING,
  AddressKey STRING,
  AddressLen INT64,
  AddressSeq INT64,
  RecordSource STRING
)
CLUSTER BY CountryCode, CountryName, LabelNo;
