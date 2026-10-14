CREATE OR REPLACE PROCEDURE `${PROJECT_ID}.${SP_DATASET_ID}.sp_load_Staging_fl_MF_Interim_Stg`(
)
BEGIN
  DECLARE startDate DATETIME;

  SET startDate = DATETIME(LAST_DAY(DATE_SUB(CURRENT_DATE(), INTERVAL 2 MONTH)), TIME '23:59:59');

  INSERT INTO `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_fl_MF_Interim_Stg`
  SELECT 
  ci.Label,
  con.CountryId,
  con.CreatedOn,
  ci.FromRf,
  ci.FromCf,
  ci.ToRf,
  ci.ToCf,
  con.ToLocality,
  con.ToPostalCode,
  con.RealisedDate,
  ci.Zone,
  con.CustomerId
  FROM `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.FWFastlabel_dbo_fl_Con` con
  JOIN `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.FWFastlabel_dbo_fl_ConItemSum` cis on cis.ConId = con.ConId
  JOIN `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.FWFastlabel_dbo_fl_ConItem` ci on ci.ConId = cis.ConId and ci.LineNo = cis.LineNo
  WHERE con.CreatedOn > startDate
    AND Con.RealisedDate IS NOT NULL
  ;

END;