CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.dv_HUB_Product`
(
  Product_HSK BYTES OPTIONS(description="Cryptographic hash key serving as the primary surrogate key for the product record."),
  Country STRING OPTIONS(description="The country or geographic market where this product is offered."),
  ProductId INT64 OPTIONS(description="Unique system identifier or primary key from the source product catalog."),
  ProductCode STRING OPTIONS(description="Commercial code, SKU, or abbreviation representing the shipping product."),
  Loaded DATETIME OPTIONS(description="Timestamp when the record was loaded into the target data warehouse pipeline."),
  ProcessId INT64 OPTIONS(description="Background ETL or batch process execution ID that inserted the record."),
  RecordSource STRING OPTIONS(description="Source application or database module name managing the product catalog.")
)
PARTITION BY DATE(Loaded);
