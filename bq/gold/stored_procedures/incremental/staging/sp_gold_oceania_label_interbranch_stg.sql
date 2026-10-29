CREATE OR REPLACE PROCEDURE `${PROJECT_ID}.${SP_DATASET_ID}.sp_load_Staging_Label_Interbranch_Stg`(
  LastBatchID INT64,
  RecordSource STRING
)
BEGIN
  DECLARE Batchsize INT64;
  DECLARE v_CountryCode INT64;
  SET Batchsize = 5000000;
  SET v_CountryCode = 0;

  IF RecordSource = 'InterBranchAU' THEN
    SET v_CountryCode = 1;
  END IF;
  IF RecordSource = 'InterBranchNZ' THEN
    SET v_CountryCode = 6;
  END IF;

  INSERT INTO `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_Label_Interbranch_Stg` (
    CountryCode,
    Country,
    LabelNo,
    InvoiceFromRF,
    InvoiceToRF,
    BatchID,
    Category,
    InvoiceDate,
    InvoiceNumber,
    ProductID,
    DeliveryDate,
    DeliveryTime,
    Price
  )
  SELECT v_CountryCode,
  CASE v_CountryCode WHEN 1 THEN 'Australia' WHEN 6 THEN 'New Zealand' END AS Country,
  d.LabelNo,
  d.Franchise AS InvoiceFromRF,
  i.PickupRFCode AS InvoiceToRF,
  d.BatchId,
  (CASE WHEN d.Franchise = i.PickupRFCode THEN 'Internal' ELSE 'Invoiced' END) AS Category,
  i.Date,
  d.InvoiceNumber,
  d.ProductId,
  DATE(d.CourierDate) AS DeliveryDate,
  d.CourierTime AS DeliveryTime,
  COALESCE(CAST(v.DeliveryCostPerProduct AS NUMERIC), 0) AS Price

  FROM `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_invbtch` b

  INNER JOIN `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_invhead` i  on  b.BatchId = i.InvoiceBatchID and b.CountryCode = i.Country
  INNER JOIN `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_labels` d  ON IFNULL(d.BatchID,0) = b.BatchID and d.InvoiceNumber = i.InvoiceNumber and d.CountryCode = b.countryCode and d.InvoiceFranchiseAccountNumber = i.DeliveryFranchisee and d.CourierDate IS NOT NULL
  LEFT JOIN `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_prods` p  on d.ProductId = p.ProductId and d.CountryCode = p.CountryCode
  LEFT JOIN `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_invdet` v  on d.InvoiceNumber = v.InvoiceNumber and i.DeliveryFranchisee = v.DeliveryFranchisee and i.Country = v.CountryCode and p.LabelPrefix = v.Prefix

  WHERE b.CountryCode = v_CountryCode  and d.PickupDelivery = 'D'
  AND b.BatchID = LastBatchID
  AND b.released = TRUE
  ;

END