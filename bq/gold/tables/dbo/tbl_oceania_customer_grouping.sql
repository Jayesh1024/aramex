DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Customer_Grouping`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Customer_Grouping`
(
  CustomerKey STRING OPTIONS(description="The primary unique alphanumeric business key mapping the customer account within the central Freight Management System (FMS) database (e.g., 'WOL0020161', 'SYD9070083'). This code establishes the baseline operational link for customer classification queries."),
  SubGroup STRING OPTIONS(description="An operational category grouping, sorting channel selection index, or tiered sub-classification code assigned to this specific merchant profile. Used by the dispatch mapping engine to partition customer processing lanes."),
  Group_Name STRING OPTIONS(description="The official commercial business name or registered trading name of the enterprise shipping account (e.g., '1Tek Biosafe', '58 Logistics', 'AU 3PL Pty Ltd'). Provides instant scannable tracking context on control room executive monitors.")
)
CLUSTER BY Group_Name, SubGroup, CustomerKey;
