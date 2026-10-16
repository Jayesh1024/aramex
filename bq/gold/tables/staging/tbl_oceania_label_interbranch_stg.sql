DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_Label_Interbranch_Stg`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_Label_Interbranch_Stg`
(
  LabelNo STRING,
  Country STRING,
  CountryCode INT64,
  BatchID INT64,
  Category STRING,
  InvoiceNumber INT64,
  InvoiceDate DATETIME,
  InvoiceFromRF STRING,
  InvoiceToRF STRING,
  ProductID INT64,
  DeliveryDate DATE,
  DeliveryTime STRING,
  Price FLOAT64
)
PARTITION BY DeliveryDate
CLUSTER BY CountryCode, InvoiceNumber, BatchID, ProductID;
