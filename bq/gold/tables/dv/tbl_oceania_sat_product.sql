DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Product`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Product`
(
  Product_HSK BYTES OPTIONS(description="System-generated hash surrogate key representing the unique product code and version for SCD2 tracking."),
  Country STRING NOT NULL OPTIONS(description="Primary country market where this shipping product offering is available and priced."),
  ProductCode STRING NOT NULL OPTIONS(description="Short alphanumeric business code uniquely identifying the product or service offering."),
  ProductId INT64 NOT NULL OPTIONS(description="System surrogate integer key assigned to the shipping product."),
  Description STRING NOT NULL OPTIONS(description="Full human-readable name or title of the shipping product or packaging."),
  ItemType STRING NOT NULL OPTIONS(description="Classification of the product item."),
  LabelPrefix STRING NOT NULL OPTIONS(description="Standardized character prefix assigned to tracking barcodes printed for this product."),
  LabelsPerBook INT64 NOT NULL OPTIONS(description="Number of physical shipping label stickers contained in a single product book/unit."),
  Price FLOAT64 NOT NULL OPTIONS(description="Default public or retail catalog price charged for the shipping product."),
  FMSBookPrice FLOAT64 NOT NULL OPTIONS(description="FMS Book Price"),
  FMSDeliveryPrice FLOAT64 NOT NULL OPTIONS(description="Portion of the master FMS price allocated specifically to final-mile delivery."),
  FMSPickupPrice FLOAT64 NOT NULL OPTIONS(description="Portion of the master FMS price allocated specifically to first-mile pickup."),
  IncludesGST INT64 NOT NULL OPTIONS(description="Flag (1=Yes, 0=No) indicating whether product pricing includes Goods and Services Tax."),
  FMSSalesType STRING NOT NULL OPTIONS(description="Business sales classification used within FMS"),
  ProductCategory STRING NOT NULL OPTIONS(description="High-level commercial grouping of products."),
  NotSoldByFSO INT64 NOT NULL OPTIONS(description="Not Sold By FSO Flag"),
  Loaded DATETIME NOT NULL OPTIONS(description="ETL metadata timestamp indicating when this record was loaded into BigQuery."),
  ProcessId INT64 NOT NULL OPTIONS(description="Internal identifier of the data pipeline or Airflow job that loaded this record."),
  RecordSource STRING NOT NULL OPTIONS(description="Name or code of the origin system providing this product reference data."),
  ValidFrom DATETIME NOT NULL OPTIONS(description="Start timestamp for which this product configuration and price state became active."),
  ValidTo DATETIME NOT NULL OPTIONS(description="End timestamp for which this product state is active (9999-12-31 if current)."),
  IsCurrent INT64 NOT NULL OPTIONS(description="Flag (1=Yes, 0=No) indicating if this is the active operational definition row."),
  SAPGroup STRING OPTIONS(description="High-level material group code mapped in the SAP ERP enterprise system."),
  SAPProductGroup STRING OPTIONS(description="Specific product group hierarchy level mapped in SAP ERP."),
  SAPSubProduct STRING OPTIONS(description="Detailed sub-product category code mapped in SAP ERP.")
);
