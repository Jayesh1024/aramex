CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Dim_RF` 
AS
SELECT
      HUB.FranchiseeCode
      ,CountryCode
      ,RFId
      ,Name
      ,LegalTradingEntity
      ,TaxNumber
      ,ABN
      ,ACN
      ,Phone
      ,Fax
      ,Address
  FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_HUB_RF` hub
JOIN `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_RF` sat
  ON sat.FranchiseeCode_HSK = hub.FranchiseeCode_HSK
WHERE sat.IsCurrent = 1