-- ==========================================================================================
-- Routine:      Load_SAT_Label_Allocation_MF
-- Description: Loads attributes into SAT_Label_Allocation_MF from Staging.fl_ConItem_Stg 
-- Example:      Exec [dv].[Load_SAT_Label_Allocation_MF] 616 
-- History:
--  25/07/2019  P. Waldron      Routine Written
--  07/11/2019  P. Waldron      Remove CountryName from Label_HSK 
--  15/08/2020  P. Waldron      Add columns from source table s_FMS_Customer
--  09/09/2020  P. Waldron      Add From/To RF/CF columns
--  05/05/2021  B. Woods        Added columns BasePriceDiscounted and ExcessPriceDiscounted
--  30/06/2022  B. Woods        Added multiple columns as per BI-266
--  18/08/2022  B. Woods        Added more columns as per BI-278
-- ==========================================================================================
CREATE OR REPLACE PROCEDURE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_store_procedure.dv_Load_SAT_Label_Allocation_MF`(
  p_ProcessID INT64,
  p_RecordSource STRING
)
BEGIN
  DECLARE v_Started DATETIME DEFAULT CURRENT_DATETIME();
  DECLARE v_Loaded DATETIME DEFAULT CURRENT_DATETIME();
  DECLARE v_Status STRING DEFAULT 'Success';
  DECLARE v_Error_Msg STRING DEFAULT NULL;
  DECLARE v_Inserted_Count INT64 DEFAULT 0;
  DECLARE v_Updated_Count INT64 DEFAULT 0;

  -- Constants for SCD Type 2
  DECLARE v_DefaultValidFrom DATETIME DEFAULT DATETIME('1900-01-01 00:00:00');
  DECLARE v_DefaultValidTo DATETIME DEFAULT DATETIME('9999-12-31 23:59:59');

  BEGIN
  DECLARE v_Started DATETIME DEFAULT CURRENT_DATETIME();
  DECLARE v_Loaded DATETIME DEFAULT CURRENT_DATETIME();
  DECLARE v_Status STRING DEFAULT 'Success';
  DECLARE v_Error_Msg STRING DEFAULT NULL;
  DECLARE v_Inserted_Count INT64 DEFAULT 0;
  DECLARE v_Updated_Count INT64 DEFAULT 0;

  -- Constants for SCD Type 2
  DECLARE v_DefaultValidFrom DATETIME DEFAULT DATETIME('1900-01-01 00:00:00');
  DECLARE v_DefaultValidTo DATETIME DEFAULT DATETIME('9999-12-31 23:59:59');

  BEGIN
    BEGIN TRANSACTION;

      -- 1. Identify Changes (Delta Logic)
      CREATE TEMP TABLE temp_SAT_MF_Labels_Toload AS
      WITH Stg AS (
        SELECT DISTINCT * FROM `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.Staging_fl_ConItem_Stg`
      ),
      Current_Sat AS (
        SELECT * FROM `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.dv_SAT_Label_Allocation_MF` WHERE IsCurrent = 1
      )
      SELECT
        S.Label AS LabelNo,
        S.CountryId AS CountryCode,
        CASE WHEN T.LabelNo IS NULL THEN 'I' ELSE 'U' END AS RType
      FROM Stg S
      LEFT JOIN Current_Sat T ON S.Label = T.LabelNo AND S.CountryId = T.CountryCode
      WHERE EXISTS (
        SELECT
          S.Label, S.ConId, S.ConItemId, S.LineNo, S.CountryId, S.CreatedOn, S.CustomerId,
          S.FromRf, S.FromCf, S.ToRf, S.ToCf, S.FMSInvoiceNo, S.FMSInvoiceDate, S.Reference,
          S.Quantity, S.ProductId, S.WeightDead, S.WeightCubic, S.WeightPriced, S.Length, S.Width, S.Height,
          S.FromBusinessName, S.FromContactName, S.FromStreetAddress, S.FromLocality, S.FromStateOrProvince,
          S.FromPostalCode, S.FromCountry, S.FromPhoneNumber, S.FromEmail, S.FromLat, S.FromLng,
          S.ToBusinessName, S.ToContactName, S.ToStreetAddress, S.ToLocality, S.ToStateOrProvince,
          S.ToPostalCode, S.ToCountry, S.ToPhoneNumber, S.ToEmail, S.ToLat, S.ToLng,
          S.RealisedDate, S.BasePrice, S.ExcessPrice, S.PickUpPriceTotal, S.DeliveryPriceTotal,
          S.BasePriceComm, S.ExcessPriceComm, S.BasePriceDiscounted, S.ExcessPriceDiscounted,
          S.ItemPrice, S.ServicePrice, S.PLBSBatchId, S.PLBSInvoiceNo, S.PLBSInvoiceDate,
          S.PLBSPrice, S.PLBSTax, S.PLBSTotal, S.DLBSBatchId, S.DLBSInvoiceNo, S.DLBSInvoiceDate,
          S.DLBSPrice, S.DLBSTax, S.DLBSTotal, S.LineHaulPrice, S.LineHaulTax, S.LineHaulTotal,
          S.Zone, S.SatchelSize, S.WeightPriceTypeId, S.SubDepot, S.ToRfSubDepotCode, S.BareProfileId,
          S.ConUpdatedOn, S.ConItemUpdatedOn, S.ItemSumPrice, S.ItemSumTax, S.ItemSumTotal,
          S.ItemSumPackageTypeId, S.LabelExternal
        EXCEPT DISTINCT
        SELECT
          T.LabelNo, T.ConId, T.ConItemId, T.LineNo, T.CountryCode, T.CreatedOn, T.CustomerId,
          T.FromRf, T.FromCf, T.ToRf, T.ToCf, T.FMSInvoiceNo, T.FMSInvoiceDate, T.Reference,
          T.Quantity, T.ProductId, T.WeightDead, T.WeightCubic, T.WeightPriced, T.Length, T.Width, T.Height,
          T.FromBusinessName, T.FromContactName, T.FromStreetAddress, T.FromLocality, T.FromStateOrProvince,
          T.FromPostalCode, T.FromCountry, T.FromPhoneNumber, T.FromEmail, T.FromLat, T.FromLng,
          T.ToBusinessName, T.ToContactName, T.ToStreetAddress, T.ToLocality, T.ToStateOrProvince,
          T.ToPostalCode, T.ToCountry, T.ToPhoneNumber, T.ToEmail, T.ToLat, T.ToLng,
          T.RealisedDate, T.BasePrice, T.ExcessPrice, T.PickUpPriceTotal, T.DeliveryPriceTotal,
          T.BasePriceComm, T.ExcessPriceComm, T.BasePriceDiscounted, T.ExcessPriceDiscounted,
          T.ItemPrice, T.ServicePrice, T.PLBSBatchId, T.PLBSInvoiceNo, T.PLBSInvoiceDate,
          T.PLBSPrice, T.PLBSTax, T.PLBSTotal, T.DLBSBatchId, T.DLBSInvoiceNo, T.DLBSInvoiceDate,
          T.DLBSPrice, T.DLBSTax, T.DLBSTotal, T.LineHaulPrice, T.LineHaulTax, T.LineHaulTotal,
          T.Zone, T.SatchelSize, T.WeightPriceTypeId, T.SubDepot, T.ToRfSubDepotCode, T.BareProfileId,
          T.ConUpdatedOn, T.ConItemUpdatedOn, T.ItemSumPrice, T.ItemSumTax, T.ItemSumTotal,
          T.ItemSumPackageTypeId, T.LabelExternal
      );

      -- 2. Update existing records (Expire old version)
      UPDATE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.dv_SAT_Label_Allocation_MF` Target
      SET IsCurrent = 0,
          ValidTo = v_Loaded
      FROM temp_SAT_MF_Labels_Toload Source
      WHERE Target.LabelNo = Source.LabelNo
        AND Target.CountryCode = Source.CountryCode
        AND UPPER(Source.RType) = 'U'
        AND Target.IsCurrent = 1;

      SET v_Updated_Count = @@row_count;

      -- 3. Insert new records
      INSERT INTO `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.dv_SAT_Label_Allocation_MF` (
        LabelNo_HSK, LabelNo, ConId, ConItemId, LineNo, CountryCode, Country,
        CreatedOn, CustomerId, FromRf, FromCf, ToRf, ToCf, FMSInvoiceNo,
        FMSInvoiceDate, Reference, Quantity, ProductId, WeightDead, WeightCubic,
        WeightPriced, Length, Width, Height, FromBusinessName, FromContactName,
        FromStreetAddress, FromLocality, FromStateOrProvince, FromPostalCode,
        FromCountry, FromPhoneNumber, FromEmail, FromLat, FromLng, ToBusinessName,
        ToContactName, ToStreetAddress, ToLocality, ToStateOrProvince, ToPostalCode,
        ToCountry, ToPhoneNumber, ToEmail, ToLat, ToLng, RealisedDate, BasePrice,
        ExcessPrice, PickUpPriceTotal, DeliveryPriceTotal, BasePriceComm,
        ExcessPriceComm, BasePriceDiscounted, ExcessPriceDiscounted, ItemPrice,
        ServicePrice, PLBSBatchId, PLBSInvoiceNo, PLBSInvoiceDate, PLBSPrice,
        PLBSTax, PLBSTotal, DLBSBatchId, DLBSInvoiceNo, DLBSInvoiceDate, DLBSPrice,
        DLBSTax, DLBSTotal, LineHaulPrice, LineHaulTax, LineHaulTotal, Zone,
        SatchelSize, WeightPriceTypeId, SubDepot, ToRfSubDepotCode, BareProfileId,
        ConUpdatedOn, ConItemUpdatedOn, ItemSumPrice, ItemSumTax, ItemSumTotal,
        ItemSumPackageTypeId, LabelExternal, Loaded, ProcessID, RecordSource,
        RecordSourceId, ValidFrom, ValidTo, IsCurrent
      )
      SELECT
        `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_store_procedure.dbo_GetHashKey`(TRIM(Stg.Label), '^') AS LabelNo_HSK,
        Stg.Label, Stg.ConId, Stg.ConItemId, Stg.LineNo, Stg.CountryId,
        IFNULL(cty.CountryName, 'Unknown'),
        Stg.CreatedOn, Stg.CustomerId, Stg.FromRf, Stg.FromCf, Stg.ToRf, Stg.ToCf,
        Stg.FMSInvoiceNo, Stg.FMSInvoiceDate, Stg.Reference, Stg.Quantity,
        Stg.ProductId, Stg.WeightDead, Stg.WeightCubic, Stg.WeightPriced,
        Stg.Length, Stg.Width, Stg.Height, Stg.FromBusinessName, Stg.FromContactName,
        Stg.FromStreetAddress, Stg.FromLocality, Stg.FromStateOrProvince,
        Stg.FromPostalCode, Stg.FromCountry, Stg.FromPhoneNumber, Stg.FromEmail,
        Stg.FromLat, Stg.FromLng, Stg.ToBusinessName, Stg.ToContactName,
        Stg.ToStreetAddress, Stg.ToLocality, Stg.ToStateOrProvince, Stg.ToPostalCode,
        Stg.ToCountry, Stg.ToPhoneNumber, Stg.ToEmail, Stg.ToLat, Stg.ToLng,
        Stg.RealisedDate, Stg.BasePrice, Stg.ExcessPrice, Stg.PickUpPriceTotal,
        Stg.DeliveryPriceTotal, Stg.BasePriceComm, Stg.ExcessPriceComm,
        Stg.BasePriceDiscounted, Stg.ExcessPriceDiscounted, Stg.ItemPrice,
        Stg.ServicePrice, Stg.PLBSBatchId, Stg.PLBSInvoiceNo, Stg.PLBSInvoiceDate,
        Stg.PLBSPrice, Stg.PLBSTax, Stg.PLBSTotal, Stg.DLBSBatchId, Stg.DLBSInvoiceNo,
        Stg.DLBSInvoiceDate, Stg.DLBSPrice, Stg.DLBSTax, Stg.DLBSTotal,
        Stg.LineHaulPrice, Stg.LineHaulTax, Stg.LineHaulTotal, Stg.Zone,
        Stg.SatchelSize, Stg.WeightPriceTypeId, Stg.SubDepot, Stg.ToRfSubDepotCode,
        Stg.BareProfileId, Stg.ConUpdatedOn, Stg.ConItemUpdatedOn, Stg.ItemSumPrice,
        Stg.ItemSumTax, Stg.ItemSumTotal, Stg.ItemSumPackageTypeId, Stg.LabelExternal,
        v_Loaded, p_ProcessID, p_RecordSource, Stg.ConItemId,
        CASE WHEN UPPER(T.RType) = 'I' THEN v_DefaultValidFrom ELSE v_Loaded END,
        v_DefaultValidTo, 1
      FROM `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.Staging_fl_ConItem_Stg` AS Stg
      JOIN temp_SAT_MF_Labels_Toload T ON T.LabelNo = Stg.Label AND T.CountryCode = Stg.CountryId
      LEFT JOIN `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_cube_gold_1.dbo_Dim_Country` AS cty ON cty.CountryCode = Stg.CountryId;

      SET v_Inserted_Count = @@row_count;

    COMMIT TRANSACTION;

  EXCEPTION WHEN ERROR THEN
    ROLLBACK TRANSACTION;
    SET v_Status = 'Failed';
    SET v_Error_Msg = @@error.message;
  END;

  -- Metadata Logging
  CALL `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_store_procedure.Staging_SaveLog`(
    'dv_Load_SAT_Label_Allocation_MF',
    p_ProcessID,
    v_Started,
    CURRENT_DATETIME(),
    v_Status,
    v_Error_Msg,
    v_Inserted_Count,
    v_Updated_Count,
    0
  );

  IF v_Status = 'Failed' THEN
    RAISE USING MESSAGE = v_Error_Msg;
  END IF;

END;