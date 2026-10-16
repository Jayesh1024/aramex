DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_ControlTarget`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_ControlTarget`
(
  Depot STRING OPTIONS(description="The unique Regional Franchisee (RF) code or central warehouse node identifier (e.g., 'BRI' for Brisbane, 'MKY' for Mackay) acting as the geographic anchor for this operational control targets definition sheet."),
  CF_Run_Number STRING OPTIONS(description="The specific localized Courier Franchisee (CF) run number, driver territory, or delivery route identifier code (e.g., '00D', 'P45') mapped to the parent depot tier."),
  CF_or_COT STRING OPTIONS(description="A categorical type indicator classifying whether the route configuration represents a standard localized 'Courier Franchisee' run (CF) or a specialized 'Couriers Please / Carrier-on-Transit' (COT) long-distance logistics channel."),
  Bay STRING OPTIONS(description="The designated physical loading bay, sorting staging dock, or terminal slot assigned to the courier run inside the depot facility for freight loading and unloading operations."),
  Number_of_cycles_per_day STRING OPTIONS(description="An operational metric defining the scheduled frequency or headcount of collection/delivery sorting cycles executed on that specific run daily (e.g., 2 or 3 waves per day)."),
  CF_Scanner_Run STRING OPTIONS(description="The technical scanner group number or mobile data terminal terminal profile designation mapped to the courier route to isolate package tracking updates on that physical run."),
  Target STRING OPTIONS(description="The specific performance benchmark, target success threshold, or operational efficiency capacity designated for that courier run to enforce localized network compliance KPIs.")
)
CLUSTER BY Depot, CF_Run_Number, CF_or_COT, Bay;
