DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Product_Grouping`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Product_Grouping`
(
  Country STRING OPTIONS(description="Primary country market where this product grouping mapping applies."),
  ProductId INT64 OPTIONS(description="Unique system identifier for the shipping product or packaging tier."),
  `Grouping` STRING OPTIONS(description="Operational or commercial category assigned to the product."),
  Product_Group STRING OPTIONS(description="High-level portfolio classification used for consolidated executive BI reporting.")
)
CLUSTER BY Country, ProductId;
