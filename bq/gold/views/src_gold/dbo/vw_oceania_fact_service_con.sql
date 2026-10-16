CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Fact_ServiceCon`
AS
SELECT s.ConId
      ,s.Country
      ,l.ProductCode
      ,l.ServiceItem
      ,l.ServiceItemId
      ,CountryId
      ,ProductId
      ,CreatedOn
      ,FMSInvoiceNo
      ,FMSInvoiceDate
      ,Price
      ,Tax
      ,Total
      ,PickUpPrice
      ,DeliveryPrice
      ,PLBSBatchId
      ,PLBSInvoiceNo
      ,PLBSInvoiceDate
      ,PLBSPrice
      ,PLBSTax
      ,PLBSTotal
      ,DLBSBatchId
      ,DLBSInvoiceNo
      ,DLBSInvoiceDate
      ,DLBSPrice
      ,DLBSTax
      ,DLBSTotal
      ,ServicePrice
      ,ServicePriceDiscountPercent
      ,ServicePriceDiscountFixed
      ,ServicePriceCommPercent
      ,ServicePriceComm
      ,UpdatedOn
  FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LNK_Product_ServiceCon` l
  LEFT JOIN `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LSAT_Product_ServiceCon` s ON l.Product_ServiceCon_HSK = s.Product_ServiceCon_HSK
  WHERE s.IsCurrent = 1