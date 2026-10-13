CREATE TABLE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.dbo_SubDepot_Grouping`
(
  CF STRING OPTIONS(description="Primary Consolidation Facility (CF) hub code at the top of the regional sorting hierarchy."),
  `Group` STRING OPTIONS(description="Regional or operational hub grouping code used to aggregate multiple depots."),
  Depot STRING OPTIONS(description="Code identifying the local operational depot or branch facility managing physical sorting."),
  RF STRING OPTIONS(description="Specific Route Facility (RF) code assigned for final-mile pickup and delivery territory execution.")
)
CLUSTER BY RF, CF, Depot;
