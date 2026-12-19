CREATE OR REPLACE PROCEDURE `${PROJECT_ID}.${SP_DATASET_ID}.dv_Load_SAT_CF`(
    IN p_ProcessID    INT64,
    IN p_RecordSource STRING
)
BEGIN

    DECLARE DefaultValidFrom DATETIME DEFAULT DATETIME '1900-01-01 00:00:00';
    DECLARE DefaultValidTo   DATETIME DEFAULT DATETIME '9999-12-31 00:00:00';
    DECLARE v_Loaded         DATETIME DEFAULT CURRENT_DATETIME();

    DECLARE Component    STRING DEFAULT 'dv_Load_SAT_CF';
    DECLARE Started      DATETIME DEFAULT CURRENT_DATETIME();
    DECLARE Ended        DATETIME;
    DECLARE Result       STRING;
    DECLARE ErrorMessage STRING;

    BEGIN

        CREATE TEMP TABLE existing_keys_dv_SAT_CF AS
        SELECT DISTINCT Courier_HSK AS k FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_CF`;
        -- -----------------------------------------------------------------------
        -- STEP 1: Expire changed current rows (IsCurrent=0, ValidTo=Loaded)
        -- -----------------------------------------------------------------------
        MERGE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_CF` AS Tgt
        USING (
            SELECT
                Courier_HSK,
                RFCode,
                CourierNumber,
                Name,
                ShortName,
                CFName,
                Address,
                EmailAddress,
                PhoneNumber,
                MobileNumber,
                BlackbayRouteId,
                CourierGroup,
                CFOwnershipModel,
                Inactive,
                ParcelConnectCFTerritory
            FROM (
                SELECT
                    Sat.Courier_HSK,
                    Stg.RFCode,
                    Stg.CourierNumber,
                    TRIM(Stg.Name)                              AS Name,
                    TRIM(Stg.ShortName)                         AS ShortName,
                    TRIM(Stg.CFName)                            AS CFName,
                    TRIM(ARRAY_TO_STRING(
                        ARRAY(
                            SELECT part FROM UNNEST([
                                NULLIF(TRIM(Stg.Address1), ''),
                                NULLIF(TRIM(Stg.Address2), ''),
                                NULLIF(TRIM(Stg.Address3), ''),
                                NULLIF(TRIM(Stg.Address4), '')
                            ]) AS part
                            WHERE part IS NOT NULL
                        ), ', '
                    ))                                          AS Address,
                    TRIM(Stg.EmailAddress)                      AS EmailAddress,
                    TRIM(Stg.PhoneNumber)                       AS PhoneNumber,
                    TRIM(Stg.Mobile)                            AS MobileNumber,
                    Stg.BlackbayRouteId,
                    TRIM(Stg.CourierGroup)                      AS CourierGroup,
                    TRIM(Stg.CFOwnershipModel)                  AS CFOwnershipModel,
                    Stg.Inactive,
                    TRIM(Stg.ParcelConnectCFTerritory)          AS ParcelConnectCFTerritory,
                    -- Deduplicate: keep one row per Courier_HSK
                    ROW_NUMBER() OVER (
                        PARTITION BY IFNULL(Sat.Courier_HSK, `${PROJECT_ID}.${SP_DATASET_ID}.dbo_GetHashKey`(Stg.RFCode || '^' || Stg.CourierNumber, '^'))
                        ORDER BY Stg.RFCode, Stg.CourierNumber
                    ) AS rn
                FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_Courier_Stg` Stg
                LEFT JOIN `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_CF` Sat
                    ON Sat.RFCode = Stg.RFCode AND Sat.CourierNumber = Stg.CourierNumber
            )
            WHERE rn = 1
        ) AS Src
        ON  Tgt.Courier_HSK = Src.Courier_HSK
        AND Tgt.IsCurrent   = 1
        -- EXCEPT change-detection replaced with column-by-column IFNULL comparison
        WHEN MATCHED AND (
            IFNULL(Tgt.RFCode,                  '') <> IFNULL(Src.RFCode,                  '')
         OR IFNULL(Tgt.CourierNumber,            '') <> IFNULL(Src.CourierNumber,            '')
         OR IFNULL(Tgt.Name,                     '') <> IFNULL(Src.Name,                     '')
         OR IFNULL(Tgt.ShortName,                '') <> IFNULL(Src.ShortName,                '')
         OR IFNULL(Tgt.CFName,                   '') <> IFNULL(Src.CFName,                   '')
         OR IFNULL(Tgt.Address,                  '') <> IFNULL(Src.Address,                  '')
         OR IFNULL(Tgt.EmailAddress,             '') <> IFNULL(Src.EmailAddress,             '')
         OR IFNULL(Tgt.PhoneNumber,              '') <> IFNULL(Src.PhoneNumber,              '')
         OR IFNULL(Tgt.MobileNumber,             '') <> IFNULL(Src.MobileNumber,             '')
         OR IFNULL(CAST(Tgt.BlackbayRouteId AS STRING), '') <> IFNULL(CAST(Src.BlackbayRouteId AS STRING), '')
         OR IFNULL(Tgt.CourierGroup,             '') <> IFNULL(Src.CourierGroup,             '')
         OR IFNULL(Tgt.CFOwnershipModel,         '') <> IFNULL(Src.CFOwnershipModel,         '')
         OR IFNULL(CAST(Tgt.Inactive AS STRING), '') <> IFNULL(CAST(Src.Inactive AS STRING), '')
         OR IFNULL(Tgt.ParcelConnectCFTerritory, '') <> IFNULL(Src.ParcelConnectCFTerritory, '')
        )
        THEN UPDATE SET
            IsCurrent = 0,
            ValidTo   = v_Loaded;

        -- -----------------------------------------------------------------------
        -- STEP 2: Insert new rows for unmatched source records (IsCurrent=1)
        -- -----------------------------------------------------------------------
        INSERT INTO `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_CF`
        (
            Courier_HSK,
            RFCode,
            CourierNumber,
            Name,
            ShortName,
            CFName,
            Address,
            EmailAddress,
            PhoneNumber,
            MobileNumber,
            BlackbayRouteId,
            CourierGroup,
            CFOwnershipModel,
            ParcelConnectCFTerritory,
            Inactive,
            Loaded,
            ProcessId,
            RecordSource,
            ValidFrom,
            ValidTo,
            IsCurrent
        )
        SELECT
            Stg.Courier_HSK,
            Stg.RFCode,
            Stg.CourierNumber,
            TRIM(Stg.Name)                              AS Name,
            TRIM(Stg.ShortName)                         AS ShortName,
            TRIM(Stg.CFName)                            AS CFName,
            TRIM(ARRAY_TO_STRING(
                ARRAY(
                    SELECT part FROM UNNEST([
                        NULLIF(TRIM(Stg.Address1), ''),
                        NULLIF(TRIM(Stg.Address2), ''),
                        NULLIF(TRIM(Stg.Address3), ''),
                        NULLIF(TRIM(Stg.Address4), '')
                    ]) AS part
                    WHERE part IS NOT NULL
                ), ', '
            ))                                          AS Address,
            TRIM(Stg.EmailAddress)                      AS EmailAddress,
            TRIM(Stg.PhoneNumber)                       AS PhoneNumber,
            TRIM(Stg.Mobile)                            AS MobileNumber,
            Stg.BlackbayRouteId,
            TRIM(Stg.CourierGroup)                      AS CourierGroup,
            TRIM(Stg.CFOwnershipModel)                  AS CFOwnershipModel,
            TRIM(Stg.ParcelConnectCFTerritory)          AS ParcelConnectCFTerritory,
            Stg.Inactive,
            CURRENT_DATETIME()                          AS Loaded,
            p_ProcessID AS ProcessID,
            p_RecordSource AS RecordSource,
            IF(Stg.Courier_HSK IN (SELECT k FROM existing_keys_dv_SAT_CF), v_Loaded, DefaultValidFrom) AS ValidFrom,
            DefaultValidTo                              AS ValidTo,
            1                                           AS IsCurrent
        FROM (
            SELECT
                *,
                `${PROJECT_ID}.${SP_DATASET_ID}.dbo_GetHashKey`(courier_stg.RFCode || '^' || courier_stg.CourierNumber, '^') AS Courier_HSK,
                ROW_NUMBER() OVER (
                    PARTITION BY RFCode, CourierNumber
                    ORDER BY RFCode, CourierNumber
                ) AS rn
            FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_Courier_Stg` courier_stg
        ) Stg
        WHERE Stg.rn = 1
          AND NOT EXISTS (
            SELECT 1 FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_CF` Tgt
            WHERE Tgt.Courier_HSK = Stg.Courier_HSK
              AND Tgt.IsCurrent   = 1
        );

    EXCEPTION WHEN ERROR THEN
        SET Result       = 'Failed';
        SET ErrorMessage = @@error.message;
        SET Ended        = CURRENT_DATETIME();
        CALL `${PROJECT_ID}.${SP_DATASET_ID}.Staging_SaveLog`(
            Component,
            p_ProcessID,
            Started,
            Ended,
            Result,
            ErrorMessage,
            0,
            0,
            -1
        );
        RAISE USING MESSAGE = 'dv_Load_SAT_CF failed: ' || ErrorMessage;
    END;

END;