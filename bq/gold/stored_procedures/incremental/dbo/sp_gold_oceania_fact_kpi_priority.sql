-- ==========================================================================================
-- Routine:     Load_Fact_KPI_Priority
-- Description: Loads any Priority labels into [dbo].[Fact_KPI_Daily_Priority]
-- Example:     Exec [dbo].[Load_Fact_KPI_Priority] 30
-- History:
--  04/05/2023  B. Woods        Routine Written
--
-- ==========================================================================================
CREATE OR REPLACE PROCEDURE `${PROJECT_ID}.${SP_DATASET_ID}.dbo_Load_Fact_KPI_Priority`(
  IN p_ProcessId INT64
)
BEGIN
DECLARE v_Component     STRING DEFAULT 'dbo_Load_Fact_KPI_Priority';
  DECLARE v_SubComponent  STRING;
  DECLARE v_Step          STRING;
  DECLARE v_Started       DATETIME;
  DECLARE v_Ended         DATETIME;
  DECLARE v_Result        STRING;
  DECLARE v_ErrorMessage  STRING;
  DECLARE v_Inserted      INT64 DEFAULT 0;
  DECLARE v_Updated       INT64 DEFAULT 0;

  SET v_Step    = 'Inserts';
  SET v_Started = CURRENT_DATETIME();

  BEGIN

    -- -----------------------------------------------------------------------
    -- Truncate and reload Priority labels
    -- -----------------------------------------------------------------------
    TRUNCATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Fact_KPI_Daily_Priority`;

    INSERT INTO `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Fact_KPI_Daily_Priority`
    (
      LabelNo,
      CountryCode,
      Category,
      ServiceType,
      CreatedOn,
      RealisedDate,
      SLA,
      KPIPickup,
      KPILEA,
      KPIDelivery,
      KPIPickupImpact,
      KPILEAImpact,
      KPIDeliveryImpact,
      DueDate,
      KPIDepartureDate,
      KPIArrivalDate,
      KPIAttemptedDate,
      KPIAttemptedDateAdjust,
      ActualDepartureDate,
      ActualDepartureRF,
      ActualDepartureCF,
      ActualDepartureType,
      ActualDepartureStatus,
      ActualFirstArrivalDate,
      ActualFirstArrivalRF,
      ActualFirstArrivalCF,
      ActualFirstArrivalType,
      ActualFirstArrivalStatus,
      ActualArrivalDate,
      ActualArrivalRF,
      ActualArrivalCF,
      ActualArrivalType,
      ActualArrivalStatus,
      ActualAttemptedDate,
      ActualAttemptedRF,
      ActualAttemptedCF,
      ActualAttemptedType,
      ActualAttemptedStatus,
      ActualDeliveryScanDate,
      ActualDeliveryRF,
      ActualDeliveryCF,
      ActualDeliveryType,
      ActualDeliveryStatus,
      LastScanDate,
      LastScanRF,
      LastScanCF,
      LastScanType,
      LastScanStatus,
      MISScanDate,
      MISRF,
      LastUpdated,
      ProcessId,
      FromRf,
      FromCf,
      ToRf,
      ToCf,
      CustomerId,
      ToLocality,
      ToPostalCode
    )
    WITH Base AS (
      SELECT
        K.LabelNo,
        K.CountryCode,
        K.Category,
        K.ServiceType,
        K.CreatedOn,
        K.RealisedDate,
        K.SLA,
        K.KPIPickup,
        K.KPILEA,
        K.KPIDelivery,
        K.KPIPickupImpact,
        K.KPILEAImpact,
        K.KPIDeliveryImpact,
        K.DueDate,
        K.KPIDepartureDate,
        K.ActualDepartureDate,
        K.ActualDepartureRF,
        K.ActualDepartureCF,
        K.ActualDepartureType,
        K.ActualDepartureStatus,
        K.ActualFirstArrivalDate,
        K.ActualFirstArrivalRF,
        K.ActualFirstArrivalCF,
        K.ActualFirstArrivalType,
        K.ActualFirstArrivalStatus,
        K.ActualArrivalDate,
        K.ActualArrivalRF,
        K.ActualArrivalCF,
        K.ActualArrivalType,
        K.ActualArrivalStatus,
        K.ActualAttemptedDate,
        K.ActualAttemptedRF,
        K.ActualAttemptedCF,
        K.ActualAttemptedType,
        K.ActualAttemptedStatus,
        K.ActualDeliveryScanDate,
        K.ActualDeliveryRF,
        K.ActualDeliveryCF,
        K.ActualDeliveryType,
        K.ActualDeliveryStatus,
        K.LastScanDate,
        K.LastScanRF,
        K.LastScanCF,
        K.LastScanType,
        K.LastScanStatus,
        K.MISScanDate,
        K.MISRF,
        K.LastUpdated,
        K.ProcessId,
        MF.FromRf,
        MF.FromCf,
        MF.ToRf,
        MF.ToCf,
        MF.CustomerId,
        MF.ToLocality,
        MF.ToPostalCode,
        CAST(COALESCE(K.KPILEA, 0) AS INT64)                               AS lea_offset,
        CAST(COALESCE(K.KPIDelivery, 0) AS INT64)                          AS del_offset,
        CAST(COALESCE(K.KPILEA, 0) + COALESCE(K.KPIDelivery, 0) AS INT64) AS lea_del_offset,
        DATETIME_TRUNC(K.ActualDepartureDate, DAY)                         AS dep_date,  -- same type as Dim_Time.Calendar_Date
        DATETIME_TRUNC(K.ActualArrivalDate, DAY)                           AS arr_date
      FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Fact_KPI_Daily` K
      LEFT JOIN `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Label_Allocation_MF` MF
        ON  MF.LabelNo     = K.LabelNo
        AND MF.IsCurrent   = 1
        AND MF.CountryCode = K.CountryCode
      WHERE (UPPER(K.ServiceType) = 'P')
    ),
      
    BusinessDayArrays AS (
      -- -----------------------------------------------------------------------
      -- One weekday calendar per destination RF (Base.ToRf), minus the dates in
      -- dbo_KPIExcludedDates for that RF. Port of SQL Server lines 137-156:
      --   LEFT JOIN KPIExcludedDates ON Calendar_Date = Date AND Franchise = MF.ToRf
      --   WHERE week_day_flag = 'Y' AND Comment IS NULL   (= anti-join; Comment is NOT NULL)
      -- A NULL ToRf (key '') gets the plain weekday calendar, as in SQL Server.
      -- -----------------------------------------------------------------------
      SELECT
        f.Franchise,
        ARRAY_AGG(dt.Calendar_Date ORDER BY dt.Calendar_Date) AS CalendarDates
      FROM (SELECT DISTINCT IFNULL(ToRf, '') AS Franchise FROM Base) f
      CROSS JOIN `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Dim_Time` dt
      LEFT JOIN `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_KPIExcludedDates` ex
        ON  ex.Date      = dt.Calendar_Date
        AND ex.Franchise = f.Franchise
      WHERE UPPER(dt.week_day_flag) = 'Y'
        AND ex.Franchise IS NULL            -- anti-join: drop excluded dates
      GROUP BY f.Franchise
    )
    SELECT
      B.LabelNo,
      B.CountryCode,
      B.Category,
      B.ServiceType,
      B.CreatedOn,
      B.RealisedDate,
      B.SLA,
      B.KPIPickup,
      B.KPILEA,
      B.KPIDelivery,
      B.KPIPickupImpact,
      B.KPILEAImpact,
      B.KPIDeliveryImpact,
      B.DueDate,
      B.KPIDepartureDate,

      -- KPIArrivalDate: KPILEA-th business day on/after ActualDepartureDate (SQL Server 137-142)
      IF(B.dep_date IS NULL, NULL,
        BD.CalendarDates[SAFE_OFFSET(
          (SELECT COUNT(*) FROM UNNEST(BD.CalendarDates) AS d WHERE d < B.dep_date) + B.lea_offset
        )])                                         AS KPIArrivalDate,

      -- KPIAttemptedDate: KPIDelivery-th business day on/after ActualArrivalDate (SQL Server 144-149)
      IF(B.arr_date IS NULL, NULL,
        BD.CalendarDates[SAFE_OFFSET(
          (SELECT COUNT(*) FROM UNNEST(BD.CalendarDates) AS d WHERE d < B.arr_date) + B.del_offset
        )])                                         AS KPIAttemptedDate,

      -- KPIAttemptedDateAdjust: (KPILEA + KPIDelivery)-th business day on/after ActualDepartureDate (SQL Server 151-156)
      IF(B.dep_date IS NULL, NULL,
        BD.CalendarDates[SAFE_OFFSET(
          (SELECT COUNT(*) FROM UNNEST(BD.CalendarDates) AS d WHERE d < B.dep_date) + B.lea_del_offset
        )])                                         AS KPIAttemptedDateAdjust,

      B.ActualDepartureDate,
      B.ActualDepartureRF,
      B.ActualDepartureCF,
      B.ActualDepartureType,
      B.ActualDepartureStatus,
      B.ActualFirstArrivalDate,
      B.ActualFirstArrivalRF,
      B.ActualFirstArrivalCF,
      B.ActualFirstArrivalType,
      B.ActualFirstArrivalStatus,
      B.ActualArrivalDate,
      B.ActualArrivalRF,
      B.ActualArrivalCF,
      B.ActualArrivalType,
      B.ActualArrivalStatus,
      B.ActualAttemptedDate,
      B.ActualAttemptedRF,
      B.ActualAttemptedCF,
      B.ActualAttemptedType,
      B.ActualAttemptedStatus,
      B.ActualDeliveryScanDate,
      B.ActualDeliveryRF,
      B.ActualDeliveryCF,
      B.ActualDeliveryType,
      B.ActualDeliveryStatus,
      B.LastScanDate,
      B.LastScanRF,
      B.LastScanCF,
      B.LastScanType,
      B.LastScanStatus,
      B.MISScanDate,
      B.MISRF,
      B.LastUpdated,
      B.ProcessId,
      B.FromRf,
      B.FromCf,
      B.ToRf,
      B.ToCf,
      B.CustomerId,
      B.ToLocality,
      B.ToPostalCode
    FROM Base B
    LEFT JOIN BusinessDayArrays BD
      ON BD.Franchise = IFNULL(B.ToRf, '');

    -- -----------------------------------------------------------------------
    -- Capture inserted row count scoped to this process
    -- -----------------------------------------------------------------------
    SET v_Inserted = (
      SELECT COUNT(*)
      FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Fact_KPI_Daily_Priority`
      WHERE ProcessId = p_ProcessId
    );

    SET v_Result = 'Success';

  EXCEPTION WHEN ERROR THEN
    SET v_Result       = CONCAT('Failed (', v_Step, ')');
    SET v_ErrorMessage = @@error.message;

    SET v_Ended        = CURRENT_DATETIME();
    SET v_SubComponent = CONCAT(v_Component, ' (', v_Step, ')');
    CALL `${PROJECT_ID}.${SP_DATASET_ID}.Staging_SaveLog`(
      v_SubComponent,
      p_ProcessId,
      v_Started,
      v_Ended,
      v_Result,
      v_ErrorMessage,
      v_Inserted,
      v_Updated,
      -1
    );
    RAISE USING MESSAGE = CONCAT(v_Result, ': ', v_ErrorMessage);
  END;

  -- -----------------------------------------------------------------------
  -- Record load metrics in log
  -- -----------------------------------------------------------------------
  SET v_Ended        = CURRENT_DATETIME();
  SET v_SubComponent = CONCAT(v_Component, ' (', v_Step, ')');

  CALL `${PROJECT_ID}.${SP_DATASET_ID}.Staging_SaveLog`(
    v_SubComponent,
    p_ProcessId,
    v_Started,
    v_Ended,
    v_Result,
    v_ErrorMessage,
    v_Inserted,
    v_Updated,
    -1
  );

END
