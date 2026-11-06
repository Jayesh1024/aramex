DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_SAT_Label_Allocation_Stg`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_SAT_Label_Allocation_Stg`
(
  LabelNo_HSK BYTES,
  LabelNo STRING,
  CountryCode INT64,
  PickupRF STRING,
  PickupCF STRING,
  DeliveryRF STRING,
  DeliveryCF STRING,
  LabelColour STRING,
  CreateDateUTC DATETIME,
  CreateDateLocal DATETIME,
  OESCustomerID INT64,
  FMSCustomerID INT64,
  IFSCustomerCode STRING,
  DLSInvoiceID INT64,
  FMSInvoiceID INT64,
  FMSProductID INT64,
  FKSource STRING,
  FKID INT64,
  Reference STRING,
  NumberOfParcels INT64,
  Price FLOAT64,
  ParcelLength FLOAT64,
  ParcelWidth FLOAT64,
  ParcelHeight FLOAT64,
  ParcelWeight FLOAT64,
  ParcelCubicWeight FLOAT64,
  RecordSource STRING,
  RecordSourceId INT64,
  Action STRING
)
PARTITION BY DATETIME_TRUNC(CreateDateUTC, MONTH)
CLUSTER BY LabelNo;
