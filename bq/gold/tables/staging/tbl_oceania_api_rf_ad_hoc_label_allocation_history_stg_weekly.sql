DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_API_RF_AdHocLabel_AllocationHistory_Stg_Weekly`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_API_RF_AdHocLabel_AllocationHistory_Stg_Weekly`
(
  HistoryID INT64,
  SystemID INT64,
  LabelColour STRING,
  LabelNumber STRING,
  CountryCode INT64,
  Franchise STRING,
  PriceSoldAtExGST FLOAT64,
  DateAllocatedUTC DATETIME,
  ExternalReference STRING,
  CustomerID INT64,
  FKID INT64,
  FKSource STRING,
  FMSInvoiceID INT64,
  FMSProductID INT64,
  AllocatedByCustomer INT64,
  CustomerUniqueID STRING,
  PickupTown STRING,
  PickupPostcode STRING,
  DeliveryTown STRING,
  DeliveryPostcode STRING,
  Weight FLOAT64,
  DateAllocatedRelativeToRF DATETIME,
  DeletedLabel INT64,
  DeliveryAddr1 STRING,
  DeliveryAddr2 STRING,
  PickupAddr1 STRING,
  PickupAddr2 STRING,
  GroupTransId STRING,
  DeliveryPhoneNo STRING,
  LengthInCm FLOAT64,
  WidthInCm FLOAT64,
  HeightInCm FLOAT64,
  CubicWeight FLOAT64
)
PARTITION BY DATE(DateAllocatedUTC)
CLUSTER BY CountryCode, HistoryID, CustomerID;
