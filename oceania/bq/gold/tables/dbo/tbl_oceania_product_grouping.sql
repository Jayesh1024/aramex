CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.dbo_Product_Grouping`
(
  Country STRING OPTIONS(description="Primary country market where this product grouping mapping applies."),
  ProductId INT64 OPTIONS(description="Unique system identifier for the shipping product or packaging tier."),
  `Grouping` STRING OPTIONS(description="Operational or commercial category assigned to the product."),
  Product_Group STRING OPTIONS(description="High-level portfolio classification used for consolidated executive BI reporting.")
)
CLUSTER BY Country, ProductId;
