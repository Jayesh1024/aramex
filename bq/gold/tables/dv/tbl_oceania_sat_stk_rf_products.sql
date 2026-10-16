DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_STK_RFProducts`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_STK_RFProducts`
(
  RFCode STRING NOT NULL OPTIONS(description="Unique identifier for the regional route or sorting facility managing this inventory and pricing."),
  ProductId INT64 NOT NULL OPTIONS(description="Identifier for the shipping product, packaging type, or service tier being stocked and priced."),
  QtyOnHand INT64 NOT NULL OPTIONS(description="Current physical count of stock/supplies available at this facility location."),
  QtyOnOrder INT64 NOT NULL OPTIONS(description="Count of stock/supplies currently in transit or ordered for replenishment to this facility."),
  DeliveryPrice FLOAT64 NOT NULL OPTIONS(description="Standard base price charged for final-mile delivery associated with this product and facility."),
  PickupPrice FLOAT64 NOT NULL OPTIONS(description="Standard base price charged for first-mile pickup associated with this product and facility."),
  CommisionPercentage FLOAT64 NOT NULL OPTIONS(description="Standard commission percentage rate allocated to third-party agents or franchises."),
  IncludesGst INT64 NOT NULL OPTIONS(description="Flag (1=Yes, 0=No) indicating if the listed prices already include Goods and Services Tax (GST)."),
  FMSBookPrice FLOAT64 NOT NULL OPTIONS(description="FMS Book Price"),
  ProductType STRING NOT NULL OPTIONS(description="Categorical classification of the product"),
  SalesRepCommissionPercentage FLOAT64 NOT NULL OPTIONS(description="Commission percentage rate awarded to internal sales representatives upon sale."),
  LocalPickup INT64 NOT NULL OPTIONS(description="Flag (1=Yes, 0=No) indicating whether local customer pickup is supported at this facility."),
  UpdatedOn DATETIME OPTIONS(description="Date and time when this pricing or inventory record was last modified in the source system."),
  UpdatedBy STRING OPTIONS(description="Username, system ID, or service account that last modified this inventory record."),
  Loaded DATETIME NOT NULL OPTIONS(description="ETL metadata timestamp indicating when this record was loaded into BigQuery."),
  RecordSource STRING NOT NULL OPTIONS(description="Name or code of the origin system providing this inventory/pricing data."),
  PRIMARY KEY (RFCode, ProductId) NOT ENFORCED
);
