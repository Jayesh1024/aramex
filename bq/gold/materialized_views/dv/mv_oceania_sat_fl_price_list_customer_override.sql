DROP MATERIALIZED VIEW IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_FL_PriceListCustomerOverride`;
CREATE MATERIALIZED VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_FL_PriceListCustomerOverride`
OPTIONS(
  allow_non_incremental_definition = true,
  max_staleness = INTERVAL "30" MINUTE
) AS
SELECT
SHA1(
    IF(
      CONCAT(
      IFNULL(NULLIF(CAST(CountryId AS STRING), ''), '') || '\r',
      IFNULL(NULLIF(CAST(CustomerId AS STRING), ''), '') || '\r',
      IFNULL(NULLIF(CAST(PriceList AS STRING), ''), '') || '\r',
      IFNULL(NULLIF(CAST(ProductId AS STRING), ''), '') || '\r') IS NULL
      OR STRPOS(CONCAT(
      IFNULL(NULLIF(CAST(CountryId AS STRING), ''), '') || '\r',
      IFNULL(NULLIF(CAST(CustomerId AS STRING), ''), '') || '\r',
      IFNULL(NULLIF(CAST(PriceList AS STRING), ''), '') || '\r',
      IFNULL(NULLIF(CAST(ProductId AS STRING), ''), '') || '\r'), '^') = 0,
      UPPER(TRIM(CONCAT(
      IFNULL(NULLIF(CAST(CountryId AS STRING), ''), '') || '\r',
      IFNULL(NULLIF(CAST(CustomerId AS STRING), ''), '') || '\r',
      IFNULL(NULLIF(CAST(PriceList AS STRING), ''), '') || '\r',
      IFNULL(NULLIF(CAST(ProductId AS STRING), ''), '') || '\r'))),
      UPPER(
        ARRAY_TO_STRING(
          ARRAY(
            SELECT TRIM(part)
            FROM UNNEST(SPLIT(CONCAT(
      IFNULL(NULLIF(CAST(CountryId AS STRING), ''), '') || '\r',
      IFNULL(NULLIF(CAST(CustomerId AS STRING), ''), '') || '\r',
      IFNULL(NULLIF(CAST(PriceList AS STRING), ''), '') || '\r',
      IFNULL(NULLIF(CAST(ProductId AS STRING), ''), '') || '\r'), '^')) AS part
          ),
          '^'
        )
      )
    )
  ) AS CustomerPriceOverride_HSK,
  CountryId,
  CustomerId,
  PriceList,
  ProductId,
  BaseDiscountPercent,
  ExcessDiscountPercent,
  BaseCommissionOverridePercent,
  BaseCommissionOverridePercentForce,
  ExcessCommissionOverridePercent,
  ExcessCommissionOverrideForce,
  'Fastway_PriceOverrides' AS RecordSource
FROM
  `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_fl_PriceListCustomerOverride`;


