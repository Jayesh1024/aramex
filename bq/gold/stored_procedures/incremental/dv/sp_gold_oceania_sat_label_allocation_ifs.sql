CREATE OR REPLACE PROCEDURE `${PROJECT_ID}.${SP_DATASET_ID}.dv_Load_SAT_Label_Allocation_IFS`(
    IN ProcessID    INT64,
    IN RecordSource STRING
)
BEGIN

    DECLARE DefaultValidFrom DATETIME DEFAULT DATETIME '1900-01-01 00:00:00';
    DECLARE DefaultValidTo   DATETIME DEFAULT DATETIME '9999-12-31 00:00:00';
    DECLARE v_Loaded         DATETIME DEFAULT CURRENT_DATETIME();

    DECLARE Component    STRING DEFAULT 'dv.Load_SAT_Label_Allocation_IFS';
    DECLARE Started      DATETIME DEFAULT CURRENT_DATETIME();
    DECLARE Ended        DATETIME;
    DECLARE Result       STRING;
    DECLARE ErrorMessage STRING;
    DECLARE Inserted     INT64 DEFAULT 0;
    DECLARE Updated      INT64 DEFAULT 0;

    BEGIN

        CREATE TEMP TABLE existing_keys_dv_SAT_Label_Allocation_IFS AS
        SELECT DISTINCT LabelNo_HSK AS k FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Label_Allocation_IFS`;
        -- -----------------------------------------------------------------------
        -- STEP 1: Expire changed current rows (IsCurrent=0, ValidTo=Loaded)
        -- -----------------------------------------------------------------------
        MERGE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Label_Allocation_IFS` AS Tgt
        USING (
            SELECT DISTINCT
                `${PROJECT_ID}.${SP_DATASET_ID}.dbo_GetHashKey`(Stg.LabelNo,'^') AS LabelNo_HSK,
                Stg.LabelNo,
                Stg.CountryCode,
                IFNULL(cty.CountryName, 'Unknown') AS Country,
                Stg.ManifestId,
                Stg.ConDate,
                Stg.ClientId,
                Stg.CustomerID,
                Stg.DeliveryCountryCode,
                Stg.CollectionCountryCode,
                Stg.DeliveryRF,
                Stg.CollectionRF,
                Stg.Quantity,
                Stg.Weight,
                Stg.Width,
                Stg.Length,
                Stg.Height,
                Stg.DateInserted,
                Stg.RecordId,
                Stg.UniqueParcelIdentifier
            FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_HDManifests_Stg` Stg
            LEFT JOIN `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Dim_Country` cty ON cty.CountryCode = Stg.CountryCode
        ) AS Src
        ON  Tgt.LabelNo_HSK = Src.LabelNo_HSK
        AND Tgt.IsCurrent   = 1
        WHEN MATCHED AND (
            -- Replicate EXCEPT change detection with proper BigQuery type casting
               IFNULL(CAST(Tgt.ManifestId AS STRING), '')            <> IFNULL(CAST(Src.ManifestId AS STRING), '')
            OR IFNULL(CAST(Tgt.ConDate AS STRING), '')               <> IFNULL(CAST(Src.ConDate AS STRING), '')
            OR IFNULL(CAST(Tgt.ClientId AS STRING), '')              <> IFNULL(CAST(Src.ClientId AS STRING), '')
            OR IFNULL(CAST(Tgt.CustomerID AS STRING), '')            <> IFNULL(CAST(Src.CustomerID AS STRING), '')
            OR IFNULL(CAST(Tgt.DeliveryCountryCode AS STRING), '')   <> IFNULL(CAST(Src.DeliveryCountryCode AS STRING), '')
            OR IFNULL(CAST(Tgt.CollectionCountryCode AS STRING), '') <> IFNULL(CAST(Src.CollectionCountryCode AS STRING), '')
            OR IFNULL(CAST(Tgt.DeliveryRF AS STRING), '')            <> IFNULL(CAST(Src.DeliveryRF AS STRING), '')
            OR IFNULL(CAST(Tgt.CollectionRF AS STRING), '')          <> IFNULL(CAST(Src.CollectionRF AS STRING), '')
            OR IFNULL(CAST(Tgt.Quantity AS STRING), '')              <> IFNULL(CAST(Src.Quantity AS STRING), '')
            OR IFNULL(CAST(Tgt.Weight AS STRING), '')                <> IFNULL(CAST(Src.Weight AS STRING), '')
            OR IFNULL(CAST(Tgt.Width AS STRING), '')                 <> IFNULL(CAST(Src.Width AS STRING), '')
            OR IFNULL(CAST(Tgt.Length AS STRING), '')                <> IFNULL(CAST(Src.Length AS STRING), '')
            OR IFNULL(CAST(Tgt.Height AS STRING), '')                <> IFNULL(CAST(Src.Height AS STRING), '')
            OR IFNULL(CAST(Tgt.DateInserted AS STRING), '')          <> IFNULL(CAST(Src.DateInserted AS STRING), '')
            OR IFNULL(CAST(Tgt.RecordId AS STRING), '')              <> IFNULL(CAST(Src.RecordId AS STRING), '')
            OR IFNULL(CAST(Tgt.UniqueParcelIdentifier AS STRING), '')<> IFNULL(CAST(Src.UniqueParcelIdentifier AS STRING), '')
        )
        THEN UPDATE SET
            IsCurrent = 0,
            ValidTo   = v_Loaded;

        SET Updated = @@ROW_COUNT;

        -- -----------------------------------------------------------------------
        -- STEP 2: Insert new rows for unmatched source records
        -- -----------------------------------------------------------------------
        INSERT INTO `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Label_Allocation_IFS`
        (
            LabelNo_HSK,
            LabelNo,
            CountryCode,
            Country,
            ManifestId,
            ConDate,
            ClientId,
            CustomerID,
            DeliveryCountryCode,
            CollectionCountryCode,
            DeliveryRF,
            CollectionRF,
            Quantity,
            Weight,
            Width,
            Length,
            Height,
            DateInserted,
            RecordId,
            Loaded,
            ProcessId,
            RecordSource,
            RecordSourceId,
            ValidFrom,
            ValidTo,
            IsCurrent,
            UniqueParcelIdentifier
        )
        SELECT DISTINCT
            Stg.LabelNo_HSK_Calculated AS LabelNo_HSK,
            Stg.LabelNo,
            Stg.CountryCode,
            IFNULL(cty.CountryName, 'Unknown') AS Country,
            Stg.ManifestId,
            Stg.ConDate,
            Stg.ClientId,
            Stg.CustomerID,
            Stg.DeliveryCountryCode,
            Stg.CollectionCountryCode,
            Stg.DeliveryRF,
            Stg.CollectionRF,
            Stg.Quantity,
            Stg.Weight,
            Stg.Width,
            Stg.Length,
            Stg.Height,
            Stg.DateInserted,
            Stg.RecordId,
            v_Loaded,
            ProcessID,
            RecordSource,
            Stg.RecordId,
            IF(Stg.LabelNo_HSK_Calculated IN (SELECT k FROM existing_keys_dv_SAT_Label_Allocation_IFS), v_Loaded, DefaultValidFrom),
            DefaultValidTo,
            1,
            Stg.UniqueParcelIdentifier
        FROM (
            SELECT
                *,
                `${PROJECT_ID}.${SP_DATASET_ID}.dbo_GetHashKey`(LabelNo, '^') AS LabelNo_HSK_Calculated
            FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_HDManifests_Stg`
        ) Stg
        LEFT JOIN `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Dim_Country` cty ON cty.CountryCode = Stg.CountryCode
        WHERE NOT EXISTS (
            SELECT 1
            FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Label_Allocation_IFS` AS Tgt
            WHERE Tgt.LabelNo_HSK = Stg.LabelNo_HSK_Calculated
              AND Tgt.IsCurrent   = 1
        );

        SET Inserted = @@ROW_COUNT;
        SET Result   = 'Success';

    EXCEPTION WHEN ERROR THEN
        SET Result       = 'Failed';
        SET ErrorMessage = @@error.message;
        SET Ended        = CURRENT_DATETIME();
        CALL `${PROJECT_ID}.${SP_DATASET_ID}.Staging_SaveLog`(
            Component,
            ProcessID,
            Started,
            Ended,
            Result,
            ErrorMessage,
            Inserted,
            Updated,
            -1
        );
        RAISE USING MESSAGE = ErrorMessage;
    END;

    -- -----------------------------------------------------------------------
    -- Audit counts based on current ProcessID
    -- -----------------------------------------------------------------------
    SET Updated = (
        SELECT IFNULL(COUNTIF(IsCurrent = 0), 0)
        FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Label_Allocation_IFS`
        WHERE ProcessId = ProcessID AND ValidTo = Loaded
    );
    SET Inserted = (
        SELECT IFNULL(COUNTIF(IsCurrent = 1), 0)
        FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Label_Allocation_IFS`
        WHERE ProcessId = ProcessID AND Loaded = Loaded
    );

    SET Ended = CURRENT_DATETIME();
    CALL `${PROJECT_ID}.${SP_DATASET_ID}.Staging_SaveLog`(
        Component,
        ProcessID,
        Started,
        Ended,
        Result,
        ErrorMessage,
        Inserted,
        Updated,
        -1
    );

END;