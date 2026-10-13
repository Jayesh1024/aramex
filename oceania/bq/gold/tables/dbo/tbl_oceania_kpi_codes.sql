CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.dbo_KPICodes`
(
  CountryCode INT64 OPTIONS(description="Standardized numeric country code context."),
  KPIGroup STRING OPTIONS(description="Primary operational classification grouping for Service Level Agreement KPI milestones."),
  SubGroup STRING OPTIONS(description="Categorical sub-grouping or tiered category code for KPI tracking."),
  ScanStatus STRING OPTIONS(description="Specific operational barcode scan status code associated with the KPI threshold.")
)
CLUSTER BY CountryCode, KPIGroup, ScanStatus;
