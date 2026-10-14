CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Label_Allocation_MF_Current`
AS
SELECT
    LabelNo,
    CountryCode,
    LabelExternal,
    CustomerId,
    Reference,
    Zone,
    ToRf,
    ToCf,
    COUNT(*) CountPerLabel
FROM
    `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Label_Allocation_MF`
        JOIN `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_IndexedViewDateRangeLimit` rl ON
        Loaded > rl.DateLimit1
            AND UPPER(rl.TargetName) = 'SAT_LABEL_ALLOCATION_MF_CURRENT'
WHERE
    IsCurrent = 1
GROUP BY
    LabelNo,
    CountryCode,
    LabelExternal,
    CustomerId,
    Reference,
    Zone,
    ToRf,
    ToCf