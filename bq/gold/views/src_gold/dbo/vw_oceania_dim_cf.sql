CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Dim_CF`
AS
SELECT        hub.RFCode, hub.CourierNumber, sat.Name, sat.ShortName, sat.CFName, sat.Address, sat.EmailAddress, sat.PhoneNumber, sat.MobileNumber, sat.BlackbayRouteId, sat.CourierGroup, sat.CFOwnershipModel, 
                         sat.Inactive, sat.ParcelConnectCFTerritory
FROM            `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_HUB_CF` AS hub INNER JOIN
                         `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_CF` AS sat ON sat.Courier_HSK = hub.Courier_HSK
WHERE        (sat.IsCurrent = 1)