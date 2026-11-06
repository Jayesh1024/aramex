DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_Label_Address_Stg`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_Label_Address_Stg`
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
