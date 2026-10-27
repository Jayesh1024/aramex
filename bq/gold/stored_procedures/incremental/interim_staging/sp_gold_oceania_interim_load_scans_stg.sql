-- ==========================================================================================
-- Routine:     Load_Scans_Stg
-- Description: Combines scan data into one table for loading into Staging_LNK_Scan_Stg
-- Example:     Exec Staging_Load_Scans_Stg 123 
-- History:
--  18/07/2020  P. Waldron      Routine Written
--  17/12/2020  B. Woods        Updated to insert rows from the new TrackAndTrace_Stg source table
-- ==========================================================================================
CREATE OR REPLACE PROCEDURE `${PROJECT_ID}.${SP_DATASET_ID}.interimStaging_Interim_Load_Scans_Stg`(
  IN p_ProcessId INT64
)
BEGIN

  DECLARE v_Component     STRING DEFAULT 'interimStaging_Interim_Load_Scans_Stg';
  DECLARE v_Started       DATETIME DEFAULT CURRENT_DATETIME();
  DECLARE v_Ended         DATETIME;
  DECLARE v_Result        STRING;
  DECLARE v_ErrorMessage  STRING;
  DECLARE v_Inserted      INT64 DEFAULT 0;
  DECLARE v_LastId        INT64 DEFAULT 0;
  DECLARE v_Loaded        DATETIME DEFAULT CURRENT_DATETIME();

  BEGIN

    INSERT INTO `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_Scans_Stg` (
      FranchiseeCode,
      CourierNo,
      LabelNo,
      CountryName,
      ScanDate,
      ScanType,
      ScanStatus,
      Latitude,
      Longitude,
      RecordSource,
      RecordSourceId,
      Loaded,
      ProcessId,
      TrackAndTraceID,
      iLocate,
      Signature,
      UploadDate
    )
    SELECT
      FranchiseeCode,
      CourierNo,
      LabelNo,
      CountryName,
      ScanDate,
      ScanType,
      ScanStatus,
      Latitude,
      Longitude,
      RecordSource,
      RecordSourceId,
      v_Loaded,
      p_ProcessId,
      TrackAndTraceID,
      iLocate,
      Signature,
      UploadDate
    FROM (
      SELECT
        stg.FranchiseeCode,
        stg.CourierNo,
        stg.LabelNo,
        DC.CountryName,
        stg.ScanType,
        stg.ScanStatus,
        stg.ScanDate,
        IFNULL(stg.Latitude,  0)          AS Latitude,
        IFNULL(stg.Longitude, 0)          AS Longitude,
        MAX(stg.RecordId)                 AS RecordSourceId,
        'Fastway.dbo_TrackAndTrace'       AS RecordSource,
        MAX(stg.ID)                       AS TrackAndTraceID,
        MAX(stg.iLocate)                  AS iLocate,
        MAX(stg.Signature)                AS Signature,
        DATE(MAX(stg.UploadDate))         AS UploadDate    -- ← cast here
      FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.InterimStaging_TrackAndTrace_Stg` AS stg
      INNER JOIN `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Dim_Country` DC
        ON DC.CountryCode = stg.CountryCode
      GROUP BY
        stg.FranchiseeCode,
        stg.CourierNo,
        stg.LabelNo,
        DC.CountryName,
        stg.ScanDate,
        stg.ScanType,
        stg.ScanStatus,
        IFNULL(stg.Latitude,  0),
        IFNULL(stg.Longitude, 0)

      /*
      UNION DISTINCT ALL
      SELECT
        Franchise        AS FranchiseeCode,
        CourierNo,
        LabelNo,
        CountryName,
        PickupDelivery   AS ScanType,
        Status           AS ScanStatus,
        ScanDate,
        IFNULL(Latitude,  0),
        IFNULL(Longitude, 0),
        MAX(RecordId)    AS RecordSourceId,
        'Fastway.dbo_Labels' AS RecordSource
      FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_Labels_Stg` AS stg
      GROUP BY
        Franchise, CourierNo, LabelNo, CountryName,
        ScanDate, PickupDelivery, Status,
        IFNULL(Latitude,  0), IFNULL(Longitude, 0)
      */
    ) AS Src;

    -- Capture inserted row count and last processed ID
    SET v_Inserted = (SELECT COUNT(*) FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_Scans_Stg` WHERE ProcessId = p_ProcessId);
    SET v_LastId   = (SELECT MAX(ID) FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.InterimStaging_TrackAndTrace_Stg`);

    SET v_Result       = 'Success';
    SET v_ErrorMessage = CONCAT('LastID = ', CAST(v_LastId AS STRING));

  EXCEPTION WHEN ERROR THEN
    SET v_Result       = CONCAT('Failed - Last ID = ', CAST(v_LastId AS STRING));
    SET v_ErrorMessage = @@error.message;

    SET v_Ended = CURRENT_DATETIME();
    CALL `${PROJECT_ID}.${SP_DATASET_ID}.Staging_SaveLog`(
      v_Component,
      p_ProcessId,
      v_Started,
      v_Ended,
      v_Result,
      v_ErrorMessage,
      v_Inserted,
      -1,
      -1
    );
    RAISE USING MESSAGE = CONCAT(v_Result, ': ', v_ErrorMessage);
  END;

  -- Record load metrics in log
  SET v_Ended = CURRENT_DATETIME();

  CALL `${PROJECT_ID}.${SP_DATASET_ID}.Staging_SaveLog`(
    v_Component,
    p_ProcessId,
    v_Started,
    v_Ended,
    v_Result,
    v_ErrorMessage,
    v_Inserted,
    -1,
    -1
  );

END;