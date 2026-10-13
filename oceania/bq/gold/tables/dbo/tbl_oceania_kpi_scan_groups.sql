CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.dbo_KPIScanGroups`
(
  CountryCode INT64 OPTIONS(description="Standardized numeric country identifier key."),
  KPIGroup STRING OPTIONS(description="Primary operational classification grouping for Service Level Agreement KPI scan milestones."),
  ScanStatus STRING OPTIONS(description="Specific operational barcode scan status code mapped to this KPI group.")
)
CLUSTER BY ScanStatus, CountryCode, KPIGroup;
