DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_CustomerCommissionOverride`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_CustomerCommissionOverride`
(
  CountryCode INT64 NOT NULL OPTIONS(description="Standardized numeric country identifier key."),
  RFCode STRING NOT NULL OPTIONS(description="Regional Franchisee (RF) depot terminal code."),
  CustomerId INT64 NOT NULL OPTIONS(description="Unique customer account identifier key."),
  ProductId INT64 NOT NULL OPTIONS(description="Freight product service classification identifier code."),
  Percentage FLOAT64 NOT NULL OPTIONS(description="Override commission percentage rate applied to the customer product lane."),
  UpdatedOn DATETIME OPTIONS(description="Timestamp recording when commission override was last modified."),
  UpdatedBy STRING OPTIONS(description="User ID or system account that applied the commission override."),
  Loaded DATETIME NOT NULL OPTIONS(description="System timestamp recording when record was ingested into data warehouse."),
  RecordSource STRING NOT NULL OPTIONS(description="Primary source database table or system name originating the record."),
  PRIMARY KEY (CountryCode, CustomerId, RFCode, ProductId) NOT ENFORCED
);
