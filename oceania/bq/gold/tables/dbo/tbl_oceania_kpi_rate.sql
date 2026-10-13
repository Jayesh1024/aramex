CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.dbo_KPIRate`
(
  DateBOM DATETIME OPTIONS(description="Beginning of Month (BOM) operational calendar date timestamp identifying the KPI performance benchmark period."),
  Rate INT64 OPTIONS(description="Target compliance percentage or benchmark KPI rate threshold set for the operational period.")
)
PARTITION BY DATE(DateBOM)
CLUSTER BY Rate;
