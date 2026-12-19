CREATE OR REPLACE PROCEDURE `${PROJECT_ID}.${SP_DATASET_ID}.dv_Load_SAT_Label_PickupRequests_SA`(
  IN p_ProcessID INT64
)
BEGIN
  DECLARE v_Loaded DATETIME DEFAULT CURRENT_DATETIME();
  DECLARE v_Component STRING DEFAULT '${PROJECT_ID}.${TARGET_DATASET_ID}.dv_Load_SAT_Label_PickupRequests_SA';
  DECLARE v_Started DATETIME DEFAULT CURRENT_DATETIME();
  DECLARE v_Ended DATETIME;
  DECLARE v_Result STRING DEFAULT 'Success';
  DECLARE v_ErrorMessage STRING DEFAULT NULL;
  DECLARE v_Inserted INT64 DEFAULT 0;

  BEGIN
    DELETE FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Label_PickupRequest`
    WHERE SAFE_CAST(CreateDateUtc AS TIMESTAMP) < TIMESTAMP(DATE_SUB(CURRENT_DATE(), INTERVAL 60 DAY))
      AND CountryCode = 24;

    UPDATE `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Label_PickupRequest` AS Tgt
    SET
        PickupRequest_HSK = Src.PickupRequest_HSK,
        LabelNo_HSK = Src.LabelNo_HSK,
        FranchiseeCode_HSK = Src.FranchiseeCode_HSK,
        Courier_HSK = Src.Courier_HSK,
        CreateDateUtc = Src.CreateDateUtc,
        ShouldPrintLabel = Src.ShouldPrintLabel,
        PickupFranchiseeCode = Src.PickupFranchiseeCode,
        PickupCourierNumber = Src.PickupCourierNumber,
        LabelNo = Src.LabelNumber,
        Country = Src.CountryName,
        CollectionDate = Src.CollectionDate,
        CollectionCycle = Src.CollectionCycle,
        PickupName = Src.PickupName,
        PickupPhone = Src.PickupPhone,
        PickupEmail = Src.PickupEmail,
        DeliveryName = Src.DeliveryName,
        DeliveryPhone = Src.DeliveryPhone,
        DeliveryEmail = Src.DeliveryEmail,
        IsMessageSent = Src.IsMessageSent,
        Weight = Src.Weight,
        Width = Src.Width,
        Height = Src.Height,
        Length = Src.Length,
        RequestingCustomerName = Src.RequestingCustomerName,
        CountryCode = Src.CountryCode,
        IsPrinted = Src.IsPrinted,
        IsComplete = Src.IsComplete,
        ConsolidationGroupId = Src.ConsolidationGroupId,
        CourierMessageResult = Src.CourierMessageResult,
        ConsolidationDateUtc = Src.ConsolidationDateUtc,
        PickupSpecialInstructions = Src.PickupSpecialInstructions,
        DeliverySpecialInstructions = Src.DeliverySpecialInstructions,
        HhcMessageId = Src.HhcMessageId,
        HasCourierRejected = Src.HasCourierRejected,
        IsRegularCollection = Src.IsRegularCollection,
        RequestingCustomerOesId = Src.RequestingCustomerOesId,
        IsCancelled = Src.IsCancelled,
        CancellationReason = Src.CancellationReason,
        CancellationTitle = Src.CancellationTitle,
        FutileScanDate = Src.FutileScanDate,
        NotReadyScanDate = Src.NotReadyScanDate,
        PickupScanDate = Src.PickupScanDate,
        MessageSentDateUtc = Src.MessageSentDateUtc,
        CourierMessageResultText = Src.CourierMessageResultText,
        RejectionReason = Src.RejectionReason,
        RejectionDate = Src.RejectionDate,
        InternalStatus = Src.InternalStatus,
        DidNotAssignCourierDuringCreation = Src.DidNotAssignCourierDuringCreation,
        IsReturnService = Src.IsReturnService,
        IsParcelConnectPickupLocation = Src.IsParcelConnectPickupLocation,
        SecondaryLabelNumber = Src.SecondaryLabelNumber,
        PickupSubDepotFranchiseeCode = Src.PickupSubDepotFranchiseeCode,
        CubicWeight = Src.CubicWeight,
        PickupCompany = Src.PickupCompany,
        DeliveryCompany = Src.DeliveryCompany,
        IsPriority = Src.IsPriority,
        Loaded = v_Loaded,
        ProcessId = p_ProcessID,
        RecordSourceId = Src.SrcId,
        RecordSource = 'PickupRequest_CT',
        SYS_CHANGE_VERSION = Src.SYS_CHANGE_VERSION
    FROM (
      WITH prep AS (
        SELECT
          Src.Id AS SrcId,
          Src.LabelNumber,
          Src.CreateDateUtc,
          Src.ShouldPrintLabel,
          Src.PickupFranchiseeCode,
          Src.PickupCourierNumber,
          Src.CollectionDate,
          Src.CollectionCycle,
          Src.PickupName,
          Src.PickupPhone,
          Src.PickupEmail,
          Src.DeliveryName,
          Src.DeliveryPhone,
          Src.DeliveryEmail,
          Src.IsMessageSent,
          Src.Weight,
          Src.Width,
          Src.Height,
          Src.Length,
          Src.RequestingCustomerName,
          Src.CountryCode,
          Src.IsPrinted,
          Src.IsComplete,
          Src.ConsolidationGroupId,
          Src.CourierMessageResult,
          Src.ConsolidationDateUtc,
          Src.PickupSpecialInstructions,
          Src.DeliverySpecialInstructions,
          Src.HhcMessageId,
          Src.HasCourierRejected,
          Src.IsRegularCollection,
          Src.RequestingCustomerOesId,
          Src.IsCancelled,
          Src.CancellationReason,
          Src.CancellationTitle,
          Src.FutileScanDate,
          Src.NotReadyScanDate,
          Src.PickupScanDate,
          Src.MessageSentDateUtc,
          Src.CourierMessageResultText,
          Src.RejectionReason,
          Src.RejectionDate,
          Src.InternalStatus,
          Src.DidNotAssignCourierDuringCreation,
          Src.IsReturnService,
          Src.IsParcelConnectPickupLocation,
          Src.SecondaryLabelNumber,
          Src.PickupSubDepotFranchiseeCode,
          Src.CubicWeight,
          Src.PickupCompany,
          Src.DeliveryCompany,
          Src.IsPriority,
          Src.SYS_CHANGE_VERSION,
          C.CountryName AS CountryName,
          `${PROJECT_ID}.${SP_DATASET_ID}.dbo_GetHashKey`(
            CONCAT(IFNULL(SUBSTR(Src.LabelNumber, 1, 12), ''), '^', IFNULL(CAST(Src.CountryCode AS STRING), ''), '^'),
            '^'
          ) AS PickupRequest_HSK,
          `${PROJECT_ID}.${SP_DATASET_ID}.dbo_GetHashKey`(IFNULL(Src.LabelNumber, ''), '^') AS LabelNo_HSK,
          `${PROJECT_ID}.${SP_DATASET_ID}.dbo_GetHashKey`(IFNULL(Src.PickupFranchiseeCode, ''), '^') AS FranchiseeCode_HSK,
          `${PROJECT_ID}.${SP_DATASET_ID}.dbo_GetHashKey`(
            CONCAT(IFNULL(Src.PickupFranchiseeCode, ''), '^', IFNULL(Src.PickupCourierNumber, '')),
            '^'
          ) AS Courier_HSK
        FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_PickupRequest_SA_Stg` AS Src
        LEFT JOIN `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Dim_Country` AS C
          ON C.CountryCode = Src.CountryCode
        WHERE Src.LabelNumber IS NOT NULL
      )
      SELECT * FROM prep
      QUALIFY ROW_NUMBER() OVER (PARTITION BY LabelNumber ORDER BY SrcId DESC) = 1
    ) AS Src
    WHERE
      Tgt.LabelNo = Src.LabelNumber AND
      Tgt.CountryCode = Src.CountryCode;

    INSERT INTO `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Label_PickupRequest` (
        PickupRequest_HSK,
        LabelNo_HSK,
        FranchiseeCode_HSK,
        Courier_HSK,
        CreateDateUtc,
        ShouldPrintLabel,
        PickupFranchiseeCode,
        PickupCourierNumber,
        LabelNo,
        Country,
        CollectionDate,
        CollectionCycle,
        PickupName,
        PickupPhone,
        PickupEmail,
        DeliveryName,
        DeliveryPhone,
        DeliveryEmail,
        IsMessageSent,
        Weight,
        Width,
        Height,
        Length,
        RequestingCustomerName,
        CountryCode,
        IsPrinted,
        IsComplete,
        ConsolidationGroupId,
        CourierMessageResult,
        ConsolidationDateUtc,
        PickupSpecialInstructions,
        DeliverySpecialInstructions,
        HhcMessageId,
        HasCourierRejected,
        IsRegularCollection,
        RequestingCustomerOesId,
        IsCancelled,
        CancellationReason,
        CancellationTitle,
        FutileScanDate,
        NotReadyScanDate,
        PickupScanDate,
        MessageSentDateUtc,
        CourierMessageResultText,
        RejectionReason,
        RejectionDate,
        InternalStatus,
        DidNotAssignCourierDuringCreation,
        IsReturnService,
        IsParcelConnectPickupLocation,
        SecondaryLabelNumber,
        PickupSubDepotFranchiseeCode,
        CubicWeight,
        PickupCompany,
        DeliveryCompany,
        IsPriority,
        Loaded,
        ProcessId,
        RecordSourceId,
        RecordSource,
        SYS_CHANGE_VERSION
    )
    SELECT
        Src.PickupRequest_HSK,
        Src.LabelNo_HSK,
        Src.FranchiseeCode_HSK,
        Src.Courier_HSK,
        Src.CreateDateUtc,
        Src.ShouldPrintLabel,
        Src.PickupFranchiseeCode,
        Src.PickupCourierNumber,
        Src.LabelNumber,
        Src.CountryName,
        Src.CollectionDate,
        Src.CollectionCycle,
        Src.PickupName,
        Src.PickupPhone,
        Src.PickupEmail,
        Src.DeliveryName,
        Src.DeliveryPhone,
        Src.DeliveryEmail,
        Src.IsMessageSent,
        Src.Weight,
        Src.Width,
        Src.Height,
        Src.Length,
        Src.RequestingCustomerName,
        Src.CountryCode,
        Src.IsPrinted,
        Src.IsComplete,
        Src.ConsolidationGroupId,
        Src.CourierMessageResult,
        Src.ConsolidationDateUtc,
        Src.PickupSpecialInstructions,
        Src.DeliverySpecialInstructions,
        Src.HhcMessageId,
        Src.HasCourierRejected,
        Src.IsRegularCollection,
        Src.RequestingCustomerOesId,
        Src.IsCancelled,
        Src.CancellationReason,
        Src.CancellationTitle,
        Src.FutileScanDate,
        Src.NotReadyScanDate,
        Src.PickupScanDate,
        Src.MessageSentDateUtc,
        Src.CourierMessageResultText,
        Src.RejectionReason,
        Src.RejectionDate,
        Src.InternalStatus,
        Src.DidNotAssignCourierDuringCreation,
        Src.IsReturnService,
        Src.IsParcelConnectPickupLocation,
        Src.SecondaryLabelNumber,
        Src.PickupSubDepotFranchiseeCode,
        Src.CubicWeight,
        Src.PickupCompany,
        Src.DeliveryCompany,
        Src.IsPriority,
        v_Loaded,
        p_ProcessID,
        Src.SrcId,
        '',
        Src.SYS_CHANGE_VERSION
    FROM (
      WITH prep AS (
        SELECT
          Src.Id AS SrcId,
          Src.LabelNumber,
          Src.CreateDateUtc,
          Src.ShouldPrintLabel,
          Src.PickupFranchiseeCode,
          Src.PickupCourierNumber,
          Src.CollectionDate,
          Src.CollectionCycle,
          Src.PickupName,
          Src.PickupPhone,
          Src.PickupEmail,
          Src.DeliveryName,
          Src.DeliveryPhone,
          Src.DeliveryEmail,
          Src.IsMessageSent,
          Src.Weight,
          Src.Width,
          Src.Height,
          Src.Length,
          Src.RequestingCustomerName,
          Src.CountryCode,
          Src.IsPrinted,
          Src.IsComplete,
          Src.ConsolidationGroupId,
          Src.CourierMessageResult,
          Src.ConsolidationDateUtc,
          Src.PickupSpecialInstructions,
          Src.DeliverySpecialInstructions,
          Src.HhcMessageId,
          Src.HasCourierRejected,
          Src.IsRegularCollection,
          Src.RequestingCustomerOesId,
          Src.IsCancelled,
          Src.CancellationReason,
          Src.CancellationTitle,
          Src.FutileScanDate,
          Src.NotReadyScanDate,
          Src.PickupScanDate,
          Src.MessageSentDateUtc,
          Src.CourierMessageResultText,
          Src.RejectionReason,
          Src.RejectionDate,
          Src.InternalStatus,
          Src.DidNotAssignCourierDuringCreation,
          Src.IsReturnService,
          Src.IsParcelConnectPickupLocation,
          Src.SecondaryLabelNumber,
          Src.PickupSubDepotFranchiseeCode,
          Src.CubicWeight,
          Src.PickupCompany,
          Src.DeliveryCompany,
          Src.IsPriority,
          Src.SYS_CHANGE_VERSION,
          C.CountryName AS CountryName,
          `${PROJECT_ID}.${SP_DATASET_ID}.dbo_GetHashKey`(
            CONCAT(IFNULL(SUBSTR(Src.LabelNumber, 1, 12), ''), '^', IFNULL(CAST(Src.CountryCode AS STRING), ''), '^'),
            '^'
          ) AS PickupRequest_HSK,
          `${PROJECT_ID}.${SP_DATASET_ID}.dbo_GetHashKey`(IFNULL(Src.LabelNumber, ''), '^') AS LabelNo_HSK,
          `${PROJECT_ID}.${SP_DATASET_ID}.dbo_GetHashKey`(IFNULL(Src.PickupFranchiseeCode, ''), '^') AS FranchiseeCode_HSK,
          `${PROJECT_ID}.${SP_DATASET_ID}.dbo_GetHashKey`(
            CONCAT(IFNULL(Src.PickupFranchiseeCode, ''), '^', IFNULL(Src.PickupCourierNumber, '')),
            '^'
          ) AS Courier_HSK
        FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_PickupRequest_SA_Stg` AS Src
        LEFT JOIN `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Dim_Country` AS C
          ON C.CountryCode = Src.CountryCode
        WHERE Src.LabelNumber IS NOT NULL
      )
      SELECT * FROM prep
      QUALIFY ROW_NUMBER() OVER (PARTITION BY LabelNumber ORDER BY SrcId DESC) = 1
    ) AS Src
    WHERE NOT EXISTS (
      SELECT 1
      FROM `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Label_PickupRequest` AS Tgt
      WHERE
        Tgt.LabelNo = Src.LabelNumber AND
        Tgt.CountryCode = Src.CountryCode
    );

    SET v_Inserted = @@row_count;

  EXCEPTION WHEN ERROR THEN
    SET v_Result = 'Failed';
    SET v_ErrorMessage = @@error.message;
    SET v_Ended = CURRENT_DATETIME();
    CALL `${PROJECT_ID}.${SP_DATASET_ID}.Staging_SaveLog`(
      v_Component,
      p_ProcessID,
      v_Started,
      v_Ended,
      v_Result,
      v_ErrorMessage,
      v_Inserted,
      -1,
      -1
    );
    RAISE USING MESSAGE = v_ErrorMessage;
  END;

  SET v_Ended = CURRENT_DATETIME();
  CALL `${PROJECT_ID}.${SP_DATASET_ID}.Staging_SaveLog`(
    v_Component,
    p_ProcessID,
    v_Started,
    v_Ended,
    v_Result,
    v_ErrorMessage,
    v_Inserted,
    -1,
    -1
  );
END;
