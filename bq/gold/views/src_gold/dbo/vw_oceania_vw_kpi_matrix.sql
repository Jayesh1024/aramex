CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_vwKPIMatrix` as
select CountryCode, PickupFranchise, DeliveryFranchise, Days from `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_NonLocalKPIMatrix`
UNION DISTINCT
select CountryCode, Franchise, Franchise, 1 from `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_LocalKPIMatrix`;