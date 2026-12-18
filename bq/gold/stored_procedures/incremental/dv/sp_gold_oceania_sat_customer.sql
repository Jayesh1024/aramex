CREATE OR REPLACE
  PROCEDURE
    `${PROJECT_ID}.${SP_DATASET_ID}.dv_Load_SAT_Customer`(
      IN p_ProcessID INT64,
      IN p_RecordSource STRING)
      BEGIN

        -- Use v_ prefix to distinguish Variables from Column names
        DECLARE
          v_DefaultValidFrom DATETIME DEFAULT DATETIME '1900-01-01 00:00:00';

DECLARE v_DefaultValidTo DATETIME DEFAULT DATETIME '9999-12-31 00:00:00';
DECLARE v_Loaded DATETIME DEFAULT CURRENT_DATETIME();

DECLARE v_Component STRING DEFAULT 'dv.Load_SAT_Customer';
DECLARE v_Started DATETIME DEFAULT CURRENT_DATETIME();
DECLARE v_Ended DATETIME;
DECLARE v_Result STRING;
DECLARE v_ErrorMessage STRING;
DECLARE v_Inserted INT64;
DECLARE v_Updated INT64;

BEGIN

        CREATE TEMP TABLE existing_keys_dv_SAT_Customer AS
        SELECT DISTINCT Customer_HSK AS k FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Customer`;
  -- -----------------------------------------------------------------------
  -- STEP 1: Expire changed current rows (IsCurrent=0, ValidTo=v_Loaded)
  -- -----------------------------------------------------------------------
  MERGE
    `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Customer`
    AS Tgt
USING (
  SELECT
    Sat.Customer_HSK,
    Stg.*
  FROM
    (
      SELECT
        CustomerKey,
        RFId,
        CustomerNumber,
        CustomerID,
        CourierNumber,
        Active,
        DeactiveDescription,
        BusinessName,
        TradingName,
        LegalEntity,
        LegEntOtherDes,
        ShortName,
        EnterpriseFastLabelParentId,
        StreetAddress1,
        StreetAddress2,
        StreetAddress3,
        PostalAddress1,
        PostalAddress2,
        PostalAddress3,
        PostCodeStreet,
        PostCodePostal,
        XLabelCustomer,
        PriceListCode,
        LastPurchDate,
        StartDate,
        B2B,
        B2C,
        TaxNumber,
        IndustryClassification,
        IndustryDescription,
        IndustryClassifcationOtherDes,
        xLabelAlcoholDeliveries,
        -- ROW_NUMBER preserved (BQ supports OVER/PARTITION BY)
        ROW_NUMBER()
          OVER (PARTITION BY CustomerKey ORDER BY Active DESC, StartDate DESC)
          AS CustRow
      FROM
        `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_FMS_Customer_Stg`
    ) Stg
  LEFT JOIN
    `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Customer`
      Sat
    ON Sat.CustomerKey = Stg.CustomerKey AND Sat.isCurrent = 1
  WHERE Stg.CustRow = 1
) AS Src
ON
  Tgt.Customer_HSK = Src.Customer_HSK
  AND Tgt.isCurrent
    = 1
      -- EXCEPT change-detection replaced with uniform CAST(... AS STRING) IFNULL comparisons
      WHEN
        MATCHED
        AND (
          IFNULL(CAST(Tgt.CustomerKey AS STRING), '')
            <> IFNULL(CAST(Src.CustomerKey AS STRING), '')
          OR IFNULL(CAST(Tgt.RFCode AS STRING), '')
            <> IFNULL(CAST(Src.RFId AS STRING), '')
          OR IFNULL(CAST(Tgt.CustomerNumber AS STRING), '')
            <> IFNULL(CAST(Src.CustomerNumber AS STRING), '')
          OR IFNULL(CAST(Tgt.FMSCustomerID AS STRING), '')
            <> IFNULL(CAST(Src.CustomerID AS STRING), '')
          OR IFNULL(CAST(Tgt.CourierNumber AS STRING), '')
            <> IFNULL(CAST(Src.CourierNumber AS STRING), '')
          OR IFNULL(CAST(Tgt.Active AS STRING), '')
            <> IFNULL(CAST(Src.Active AS STRING), '')
          OR IFNULL(CAST(Tgt.DeactiveDescription AS STRING), '')
            <> IFNULL(CAST(Src.DeactiveDescription AS STRING), '')
          OR IFNULL(CAST(Tgt.ParentId AS STRING), '')
            <> IFNULL(CAST(Src.EnterpriseFastLabelParentId AS STRING), '')
          OR IFNULL(CAST(Tgt.CustomerName AS STRING), '')
            <> IFNULL(CAST(Src.BusinessName AS STRING), '')
          OR IFNULL(CAST(Tgt.TradingName AS STRING), '')
            <> IFNULL(CAST(Src.TradingName AS STRING), '')
          OR IFNULL(CAST(Tgt.StreetAddress1 AS STRING), '')
            <> IFNULL(CAST(TRIM(Src.StreetAddress1) AS STRING), '')
          OR IFNULL(CAST(Tgt.StreetAddress2 AS STRING), '')
            <> IFNULL(CAST(TRIM(Src.StreetAddress2) AS STRING), '')
          OR IFNULL(CAST(Tgt.StreetAddress3 AS STRING), '')
            <> IFNULL(CAST(TRIM(Src.StreetAddress3) AS STRING), '')
          OR IFNULL(CAST(Tgt.PostalAddress1 AS STRING), '')
            <> IFNULL(CAST(TRIM(Src.PostalAddress1) AS STRING), '')
          OR IFNULL(CAST(Tgt.PostalAddress2 AS STRING), '')
            <> IFNULL(CAST(TRIM(Src.PostalAddress2) AS STRING), '')
          OR IFNULL(CAST(Tgt.PostalAddress3 AS STRING), '')
            <> IFNULL(CAST(TRIM(Src.PostalAddress3) AS STRING), '')
          OR IFNULL(CAST(Tgt.PostCodeStreet AS STRING), '')
            <> IFNULL(CAST(TRIM(Src.PostCodeStreet) AS STRING), '')
          OR IFNULL(CAST(Tgt.PostCodePostal AS STRING), '')
            <> IFNULL(CAST(TRIM(Src.PostCodePostal) AS STRING), '')
          OR IFNULL(CAST(Tgt.XLabelCustomer AS STRING), '')
            <> IFNULL(CAST(Src.XLabelCustomer AS STRING), '')
          OR IFNULL(CAST(Tgt.PriceListCode AS STRING), '')
            <> IFNULL(CAST(Src.PriceListCode AS STRING), '')
          OR IFNULL(CAST(Tgt.LastPurchDate AS STRING), '')
            <> IFNULL(CAST(Src.LastPurchDate AS STRING), '')
          OR IFNULL(CAST(Tgt.StartDate AS STRING), '')
            <> IFNULL(CAST(Src.StartDate AS STRING), '')
          OR IFNULL(CAST(Tgt.B2B AS STRING), '')
            <> IFNULL(CAST(Src.B2B AS STRING), '')
          OR IFNULL(CAST(Tgt.B2C AS STRING), '')
            <> IFNULL(CAST(Src.B2C AS STRING), '')
          OR IFNULL(CAST(Tgt.TaxNumber AS STRING), '')
            <> IFNULL(CAST(TRIM(Src.TaxNumber) AS STRING), '')
          OR IFNULL(CAST(Tgt.IndustryClassifcation AS STRING), '')
            <> IFNULL(CAST(TRIM(Src.IndustryClassification) AS STRING), '')
          OR IFNULL(CAST(Tgt.IndustryDescription AS STRING), '')
            <> IFNULL(CAST(TRIM(Src.IndustryDescription) AS STRING), '')
          OR IFNULL(CAST(Tgt.IndustryClassifcationOtherDes AS STRING), '')
            <> IFNULL(CAST(TRIM(Src.IndustryClassifcationOtherDes) AS STRING), '')
          OR IFNULL(CAST(Tgt.xLabelAlcoholDeliveries AS STRING), '')
            <> IFNULL(CAST(Src.xLabelAlcoholDeliveries AS STRING), ''))
        THEN UPDATE
SET
  IsCurrent = 0,
  ValidTo = v_Loaded;

-- -----------------------------------------------------------------------
-- STEP 2: Insert new rows for unmatched source records (IsCurrent=1)
-- -----------------------------------------------------------------------
INSERT INTO `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Customer`
  (
    Customer_HSK,
    CustomerKey,
    RFCode,
    CustomerNumber,
    FMSCustomerID,
    CourierNumber,
    Active,
    DeactiveDescription,
    ParentId,
    CustomerName,
    TradingName,
    StreetAddress1,
    StreetAddress2,
    StreetAddress3,
    PostalAddress1,
    PostalAddress2,
    PostalAddress3,
    PostCodeStreet,
    PostCodePostal,
    XLabelCustomer,
    PriceListCode,
    LastPurchDate,
    StartDate,
    B2B,
    B2C,
    TaxNumber,
    IndustryClassifcation,
    IndustryDescription,
    IndustryClassifcationOtherDes,
    xLabelAlcoholDeliveries,
    Loaded,
    ProcessId,
    RecordSource,
    RecordSourceId,
    ValidFrom,
    ValidTo,
    IsCurrent)
SELECT
  Stg.Customer_HSK,
  Stg.CustomerKey,
  Stg.RFId AS RFCode,
  Stg.CustomerNumber,
  Stg.CustomerID AS FMSCustomerID,
  Stg.CourierNumber,
  Stg.Active,
  Stg.DeactiveDescription,
  Stg.EnterpriseFastLabelParentId AS ParentId,
  Stg.BusinessName AS CustomerName,
  Stg.TradingName,
  TRIM(Stg.StreetAddress1),
  TRIM(Stg.StreetAddress2),
  TRIM(Stg.StreetAddress3),
  TRIM(Stg.PostalAddress1),
  TRIM(Stg.PostalAddress2),
  TRIM(Stg.PostalAddress3),
  TRIM(Stg.PostCodeStreet),
  TRIM(Stg.PostCodePostal),
  Stg.XLabelCustomer,
  Stg.PriceListCode,
  Stg.LastPurchDate,
  Stg.StartDate,
  Stg.B2B,
  Stg.B2C,
  TRIM(Stg.TaxNumber),
  TRIM(Stg.IndustryClassification),
  TRIM(Stg.IndustryDescription),
  TRIM(Stg.IndustryClassifcationOtherDes),
  Stg.xLabelAlcoholDeliveries,
  v_Loaded,
  p_ProcessID,
  p_RecordSource,
  Stg.CustomerID AS RecordSourceId,
  IF(Stg.Customer_HSK IN (SELECT k FROM existing_keys_dv_SAT_Customer), v_Loaded, v_DefaultValidFrom) AS ValidFrom,
  v_DefaultValidTo,
  1 AS IsCurrent
FROM
  (
    SELECT
      *,
      ROW_NUMBER()
        OVER (PARTITION BY CustomerKey ORDER BY Active DESC, StartDate DESC)
        AS CustRow,
      `${PROJECT_ID}.${SP_DATASET_ID}.dbo_GetHashKey`(
        TRIM(CAST(cust_stg.CustomerKey AS STRING)), '^') AS Customer_HSK
    FROM
      `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_FMS_Customer_Stg`
        cust_stg
  ) Stg
LEFT JOIN
  `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Customer`
    Sat
  ON Sat.CustomerKey = Stg.CustomerKey AND Sat.isCurrent = 1
WHERE
  Stg.CustRow = 1
  AND NOT EXISTS(
    SELECT 1
    FROM
      `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Customer`
        Tgt
    WHERE
      Tgt.Customer_HSK = Stg.Customer_HSK
      AND Tgt.isCurrent = 1
  );

SET v_Result = 'Success';

EXCEPTION WHEN ERROR THEN
SET v_Result = 'Failed';

SET v_ErrorMessage = @@error.message;

SET v_Ended = CURRENT_DATETIME();

CALL
  `${PROJECT_ID}.${SP_DATASET_ID}.Staging_SaveLog`(
    v_Component,
    p_ProcessID,
    v_Started,
    v_Ended,
    v_Result,
    v_ErrorMessage,
    IFNULL(v_Inserted, 0),
    IFNULL(v_Updated, 0),
    -1);

RAISE USING MESSAGE = v_ErrorMessage;

END;

SET v_Updated = (
  SELECT IFNULL(COUNTIF(IsCurrent = 0 AND ProcessId = p_ProcessID), 0)
  FROM
    `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Customer`
);

SET v_Inserted = (
  SELECT IFNULL(COUNTIF(IsCurrent = 1 AND ProcessId = p_ProcessID), 0)
  FROM
    `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Customer`
);

SET v_Ended = CURRENT_DATETIME();

CALL
  `${PROJECT_ID}.${SP_DATASET_ID}.Staging_SaveLog`(
    v_Component,
    p_ProcessID,
    v_Started,
    v_Ended,
    v_Result,
    v_ErrorMessage,
    v_Inserted,
    v_Updated,
    -1);

END;