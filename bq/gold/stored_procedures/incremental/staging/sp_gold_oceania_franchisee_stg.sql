CREATE OR REPLACE PROCEDURE `${PROJECT_ID}.${SP_DATASET_ID}.sp_load_Staging_Franchisee_Stg`(
)
BEGIN
  INSERT INTO `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_Franchisee_Stg`
  SELECT
      FranchiseeCode, f.CountryCode, c.Country, f.RFId, 
      f.Name, f.Email, f.LegalTradingEntity, f.ABN, f.ACN, f.TaxNumber,
      f.Add1, f.Add2, f.Add3, f.Add4, f.Phone, f.Fax,
      f.FranchiseEnquiryEmail, f.State, f.Suburb, f.PostCode, 
      f.Phone2, f.AccountsEmail, f.FMSType,
      CAST(CompanyOwnedRF AS INT64) AS CompanyOwnedRF,
      CAST(UsingWebFMSBanking AS INT64) AS UsingWebFMSBanking
  FROM `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_Franchisee` f 
  LEFT JOIN `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_Country` c ON c.Code = f.CountryCode
  ;

END;