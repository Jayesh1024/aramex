CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Fact_ServiceItem`
AS
SELECT       s.LabelNo, s.Country,s.ProductCode, s.ServiceItem, s.CountryCode, s.ProductId, s.ServiceItemId, s.CreatedOn, s.ConId, s.LineNo, s.FMSInvoiceNo, s.FMSInvoiceDate, s.Price, s.PickUpPrice, s.DeliveryPrice, s.DLBSPrice
FROM         `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LSAT_Label_Product_ServiceItem` AS s
WHERE        (s.IsCurrent = 1)