DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Label_Distribution`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Label_Distribution`
(
  LabelNo_HSK BYTES OPTIONS(description="Hashed surrogate key uniquely identifying the physical parcel tracking label."),
  LabelNo STRING OPTIONS(description="Unique physical barcode tracking label number printed on the parcel."),
  CountryCode INT64 OPTIONS(description="Standardized numeric country identifier key."),
  Country STRING OPTIONS(description="Official localized country name context."),
  Electronic_CustomerType STRING OPTIONS(description="Electronic consignment portal customer account type classification."),
  Electronic_CustomerID STRING OPTIONS(description="Unique customer account identifier registered in the electronic consignment portal."),
  Electronic_Reference STRING OPTIONS(description="Merchant or customer reference number created via electronic consignment booking."),
  FastLabel_ConsignmentID INT64 OPTIONS(description="Unique consignment identifier assigned within the FastLabel printing system."),
  FastLabel_DestinationRF STRING OPTIONS(description="Destination Regional Franchisee depot code mapped within FastLabel."),
  Distribution_Date DATETIME OPTIONS(description="Operational timestamp recording when the label was formally distributed/issued."),
  Distribution_FranchiseeCode STRING OPTIONS(description="Franchisee short-code responsible for distributing the label batch."),
  OESCustomerID INT64 OPTIONS(description="Customer account key mapped within the Order Entry System (OES)."),
  FMSCustomerID INT64 OPTIONS(description="Customer account key mapped within the Freight Management System (FMS)."),
  FMSRfID STRING OPTIONS(description="Regional Franchisee identifier key in FMS."),
  Loaded DATETIME OPTIONS(description="System timestamp recording when the record was ingested into the data warehouse."),
  ProcessId INT64 OPTIONS(description="Background ETL or batch execution job identifier."),
  RecordSource STRING OPTIONS(description="Source system or database table originating the label distribution event."),
  RecordSourceID INT64 OPTIONS(description="Primary surrogate key or record ID in the originating source system."),
  ValidFrom DATETIME OPTIONS(description="Effective calendar start timestamp for this satellite label distribution version."),
  ValidTo DATETIME OPTIONS(description="Effective calendar expiry timestamp for this satellite label distribution version."),
  IsCurrent INT64 OPTIONS(description="Boolean status flag indicating whether this is the active current version of the record.")
)
PARTITION BY DATE(ValidTo)
CLUSTER BY CountryCode, IsCurrent, LabelNo, ProcessId;
