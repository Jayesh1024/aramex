CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.dbo_KPIExcludedLabels`
(
  CountryCode INT64 OPTIONS(description="Standardized numeric country identifier key."),
  CountryName STRING OPTIONS(description="Official localized name of the country entity."),
  LabelPrefix STRING OPTIONS(description="Bar-code or tracking label prefix string designated for exclusion from SLA KPI calculations.")
)
CLUSTER BY CountryCode, LabelPrefix;
