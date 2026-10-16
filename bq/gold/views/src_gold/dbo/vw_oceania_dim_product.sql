CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Dim_Product`
AS
SELECT hub.Country, hub.ProductCode, sat.ProductId, sat.Description, sat.ItemType, sat.LabelPrefix, sat.LabelsPerBook, sat.Price, sat.FMSBookPrice, sat.FMSDeliveryPrice, sat.FMSPickupPrice, sat.IncludesGST, sat.FMSSalesType, sat.ProductCategory, sat.NotSoldByFSO, sat.SAPGroup, sat.SAPProductGroup, sat.SAPSubProduct
FROM   `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_HUB_Product` AS hub INNER JOIN
             `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Product` AS sat ON hub.Product_HSK = sat.Product_HSK
WHERE (sat.IsCurrent = 1)