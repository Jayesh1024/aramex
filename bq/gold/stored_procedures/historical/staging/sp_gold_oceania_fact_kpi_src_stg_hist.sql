-- ==========================================================================================
-- Routine:     Load_Fact_KPI_Src_Stg_Hist
-- Description: One-shot historical load of Fact KPI source scans from dv_LNK_Scan.
--              No LoadControl window, no late-upload catch-up (Part 2), no watermark update.
-- Example:     CALL Staging_Load_Fact_KPI_Src_Stg_Hist(2574);
-- ==========================================================================================
CREATE OR REPLACE PROCEDURE `${PROJECT_ID}.${SP_DATASET_ID}.Staging_Load_Fact_KPI_Src_Stg_Hist`(
    IN p_ProcessID INT64
)
BEGIN
    -- Core Variables
    DECLARE v_Component STRING DEFAULT '${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_Load_Fact_KPI_Src_Stg';
    DECLARE v_Step STRING DEFAULT 'Initialization';

    DECLARE v_Started DATETIME DEFAULT CURRENT_DATETIME();
    DECLARE v_Ended DATETIME;
    DECLARE v_Result STRING DEFAULT 'Success';
    DECLARE v_ErrorMessage STRING;
    DECLARE v_Inserted INT64 DEFAULT 0;

    BEGIN
        SET v_Step = 'Part1';

        INSERT INTO `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_Fact_KPI_Src_Stg` (
            LabelNo, CountryCode, ScanDateTime, ScanType, ScanStatus, FranchiseeCode, 
            CourierNumber, ScanDate, CreatedOn, FromRf, FromCf, ToRf, ToCf, 
            ToLocality, ToPostalCode, RealisedDate, Zone, CustomerId, TrackAndTraceID
        )
        SELECT 
            MF.LabelNo,
            MF.CountryCode,
            R.ScanDate,
            R.ScanType,
            R.ScanStatus,
            R.FranchiseeCode,
            R.CourierNumber,
            DATE(R.ScanDate),
            MF.CreatedOn,
            MF.FromRf,
            MF.FromCf,
            MF.ToRf,
            MF.ToCf,
            MF.ToLocality,
            MF.ToPostalCode,
            MF.RealisedDate,
            MF.Zone,
            MF.CustomerId,
            R.TrackAndTraceID
        FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_LNK_Scan` R 
        JOIN `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Label_Allocation_MF` MF 
            ON MF.Country = R.CountryName
            AND MF.LabelNo = R.LabelNo 
            AND MF.IsCurrent = 1 
            AND MF.RealisedDate IS NOT NULL
        WHERE (UPPER(R.CountryName) = 'AUSTRALIA' OR UPPER(R.CountryName) = 'NEW ZEALAND');

        SET v_Inserted = @@row_count;

        SET v_Ended = CURRENT_DATETIME();
        CALL `${PROJECT_ID}.${SP_DATASET_ID}.Staging_SaveLog`(
            CONCAT(v_Component, '-Part1'),
            p_ProcessID,
            v_Started,
            v_Ended,
            v_Result,
            v_ErrorMessage,
            v_Inserted,
            -1,
            -1
        ); 

    EXCEPTION WHEN ERROR THEN
        -- Catch errors and log them accurately based on the v_Step it failed on
        SET v_Result = 'Failed';
        SET v_ErrorMessage = @@error.message;
        
        CALL `${PROJECT_ID}.${SP_DATASET_ID}.Staging_SaveLog`(
            CONCAT(v_Component, '-', v_Step),
            p_ProcessID,
            v_Started,
            CURRENT_DATETIME(),
            v_Result,
            v_ErrorMessage,
            v_Inserted,
            -1,
            -1
        );
        RAISE USING MESSAGE = v_ErrorMessage;
    END;
END;
