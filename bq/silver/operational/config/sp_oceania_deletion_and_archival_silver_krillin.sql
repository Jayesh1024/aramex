CREATE OR REPLACE PROCEDURE `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_store_procedure.sp_oceania_deletion_and_archival_silver_krillin`(
  IN source_table STRING, 
  IN target_table STRING, 
  IN max_batch_ts TIMESTAMP
)

BEGIN

-- =============================================================================
-- sp_oceania_deletion_test_2  (del-only SP v2)
-- =============================================================================
-- PURPOSE:
--   Deletion-only SP. Reads DELETE events from bronze, classifies each
--   record via three gates, writes classified records to the del_ table.
--   Silver is never touched.
--
-- GATE BEHAVIOUR:
--   Gate 1 — filter WHERE (inclusion gate)
--     All filter cols CAST to STRING — works for INT64, STRING, FLOAT64 etc.
--     Col with dot prefix (P.CountryID) → CAST(P.CountryID AS STRING)
--     Plain col (CountryID)             → CAST(S.`CountryID` AS STRING)
--     Empty filters → cfg_filter_sql = "TRUE" (all records pass)
--     Failing records silently dropped from del_. Silver still deletes them.
--
--   Gate 2 — retention_days IS NOT NULL
--     No matched period key + no "default" → silently dropped from del_.
--     Silver still deletes them.
--
--   Gate 3 — days_since vs retention_days
--     days_since <= retention_days → is_deleted=TRUE,  is_archived=FALSE
--     days_since >  retention_days → is_deleted=FALSE, is_archived=TRUE
--     days_since IS NULL           → is_deleted=TRUE
--
-- IDEMPOTENT:
--   MERGE WHEN NOT MATCHED only — same DELETE event across 3-hour overlap
--   batches written exactly once.
--
-- EXITS EARLY (returns del_inserted=0) when:
--   retention_config IS NULL on the metadata row
--   cfg_del_table or cfg_del_dataset not set in retention_config
-- =============================================================================

-- ============================================================
-- DECLARATIONS
-- ============================================================
DECLARE primary_key                 STRING;
DECLARE column_list                 STRING;
DECLARE insert_values               STRING;
DECLARE src_insert_values           STRING;  -- insert_values with S.` → src.`
DECLARE merge_on_condition          STRING;
DECLARE partition_list              STRING;
DECLARE last_read_ts                TIMESTAMP;
DECLARE v_ingestion_time            TIMESTAMP;

-- del_ routing config
DECLARE retention_config            JSON;
DECLARE cfg_del_table               STRING;
DECLARE cfg_del_dataset             STRING;
DECLARE cfg_lookup_col              STRING;
DECLARE cfg_archive_date_col        STRING;
DECLARE cfg_filter_sql              STRING DEFAULT "TRUE";
DECLARE cfg_retention_case          STRING;
DECLARE del_rows_inserted           INT64  DEFAULT 0;
DECLARE temp_table_sql              STRING;
DECLARE del_merge_sql               STRING;
DECLARE fq_temp_table               STRING;

-- dynamic type detection
DECLARE days_since_sql              STRING;
DECLARE cfg_lookup_col_type         STRING;
DECLARE cfg_archive_col_type        STRING;
DECLARE cfg_parent_table            STRING;
DECLARE cfg_parent_join_on          STRING;
DECLARE cfg_parent_lookup_col       STRING;
DECLARE cfg_parent_archive_date_col STRING;
DECLARE cfg_parent_join_sql         STRING;
DECLARE cfg_lookup_subject          STRING;

-- job metrics
DECLARE last_job                    STRING;
DECLARE cfg_default_period          STRING;  -- default period for tables with no lookup_col

-- ============================================================
-- STEP 1 — Fetch config from metadata table
-- ============================================================
SET (primary_key, retention_config) = (
  SELECT AS STRUCT
    primary_key,
    retention_config
  FROM `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_config_tables.bq_tb_oceania_incremental_table_metadata`
  WHERE CONCAT(bronze_bq_dataset_name, '.', bronze_bq_table_name)
      = SPLIT(source_table, '.')[OFFSET(1)] || '.' || SPLIT(source_table, '.')[OFFSET(2)]
  LIMIT 1
);

-- Parse scalar values from retention_config JSON
SET cfg_del_table               = JSON_VALUE(retention_config, '$.del_table');
SET cfg_del_dataset             = JSON_VALUE(retention_config, '$.del_dataset');
SET cfg_lookup_col              = JSON_VALUE(retention_config, '$.retention.lookup_col');
SET cfg_archive_date_col        = JSON_VALUE(retention_config, '$.retention.archive_date_col');
SET cfg_parent_table            = JSON_VALUE(retention_config, '$.parent_lookup.table');
SET cfg_parent_join_on          = JSON_VALUE(retention_config, '$.parent_lookup.join_on');
SET cfg_parent_lookup_col       = JSON_VALUE(retention_config, '$.parent_lookup.lookup_col');
SET cfg_parent_archive_date_col = JSON_VALUE(retention_config, '$.parent_lookup.archive_date_col');

-- Exit early when no del_ config on this table
IF cfg_del_table IS NULL OR cfg_del_dataset IS NULL THEN
  SELECT 0 AS del_inserted;
  RETURN;
END IF;

-- Temp table name — prefixed temp_del_ to avoid collision with silver SP
SET fq_temp_table = CONCAT(
  'temp_del_', SUBSTR(SPLIT(target_table, '.')[OFFSET(2)], 1, 50)
);

-- ============================================================
-- STEP 2 — Build PARTITION BY list for deduplication window
-- ============================================================
SET partition_list = (
    SELECT STRING_AGG(
        CASE
            WHEN EXISTS (
                SELECT 1
                FROM `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_bronze.INFORMATION_SCHEMA.COLUMN_FIELD_PATHS`
                WHERE table_name  = SPLIT(source_table, '.')[OFFSET(2)]
                AND   field_path  = CONCAT('payload.', TRIM(pk_col))
                AND   data_type  LIKE 'STRUCT<date INT64, time INT64>%'
            )
            THEN CONCAT(
                "CAST(CAST(TIMESTAMP_ADD(TIMESTAMP(DATE_FROM_UNIX_DATE(`", TRIM(pk_col), "`.date)), ",
                "INTERVAL CAST(`", TRIM(pk_col), "`.time AS INT64) MICROSECOND) AS DATETIME) AS STRING)"
            )
            WHEN col.data_type = 'STRING'
            THEN CONCAT('TRIM(CAST(`', TRIM(pk_col), '` AS STRING))')
            ELSE CONCAT('CAST(`', TRIM(pk_col), '` AS STRING)')
        END
    , ', ')
    FROM UNNEST(SPLIT(primary_key, ',')) AS pk_col
    JOIN `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.INFORMATION_SCHEMA.COLUMNS` col
        ON  UPPER(col.column_name) = UPPER(TRIM(pk_col))
        AND col.table_name = SPLIT(target_table, '.')[OFFSET(2)]
);

-- ============================================================
-- STEP 3 — Build MERGE ON condition (uses TD alias for del_ target)
-- ============================================================
SET merge_on_condition = (
    SELECT STRING_AGG(
        CASE
            WHEN col.data_type = 'DATETIME' THEN CONCAT(
                "(TD.`", TRIM(pk_col), "` = CAST(TIMESTAMP_ADD(",
                "TIMESTAMP(DATE_FROM_UNIX_DATE(src.`", TRIM(pk_col), "`.date)), ",
                "INTERVAL CAST(src.`", TRIM(pk_col), "`.time AS INT64) MICROSECOND) AS DATETIME) ",
                "OR (TD.`", TRIM(pk_col), "` IS NULL AND src.`", TRIM(pk_col), "` IS NULL))"
            )
            WHEN col.data_type = 'STRING' THEN CONCAT(
                "(TD.`", TRIM(pk_col), "` = TRIM(CAST(src.`", TRIM(pk_col), "` AS STRING)) ",
                "OR (TD.`", TRIM(pk_col), "` IS NULL AND src.`", TRIM(pk_col), "` IS NULL))"
            )
            ELSE CONCAT(
                "(TD.`", TRIM(pk_col), "` = src.`", TRIM(pk_col), "` ",
                "OR (TD.`", TRIM(pk_col), "` IS NULL AND src.`", TRIM(pk_col), "` IS NULL))"
            )
        END
    , ' AND ')
    FROM UNNEST(SPLIT(primary_key, ',')) AS pk_col
    JOIN `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.INFORMATION_SCHEMA.COLUMNS` col
        ON  UPPER(col.column_name) = UPPER(TRIM(pk_col))
        AND col.table_name = SPLIT(target_table, '.')[OFFSET(2)]
);

-- ============================================================
-- STEP 4 — Fetch pipeline watermark with 3-hour overlap
-- ============================================================
SET last_read_ts = (
    SELECT
        TIMESTAMP_SUB(
            IFNULL(
                last_processed_read_timestamp,
                TIMESTAMP('1900-01-01 00:00:00 UTC')
            ),
            INTERVAL 3 HOUR
        )
    FROM `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_config_tables.bq_tb_oceania_incremental_table_metadata`
    WHERE CONCAT(bronze_bq_dataset_name, '.', bronze_bq_table_name)
        = SPLIT(source_table, '.')[OFFSET(1)] || '.' || SPLIT(source_table, '.')[OFFSET(2)]
    LIMIT 1
);

-- ============================================================
-- STEP 5 — Column list (silver schema, excludes ingestion_time)
-- Used in:
--   outer SELECT of USING block (bare col names from classified CTE)
--   INSERT column list in MERGE
-- ============================================================
SET column_list = (
    SELECT STRING_AGG(CONCAT('`', column_name, '`'), ',' ORDER BY ordinal_position)
    FROM `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.INFORMATION_SCHEMA.COLUMNS`
    WHERE table_name  = SPLIT(target_table, '.')[OFFSET(2)]
    AND   column_name != 'ingestion_time'
);

-- ============================================================
-- STEP 6 — INSERT VALUES list
-- insert_values    — uses S.`col` — correct inside classified CTE
-- src_insert_values — uses src.`col` — correct inside MERGE INSERT VALUES
-- ============================================================
SET insert_values = (
    SELECT STRING_AGG(
        CASE
            WHEN data_type = 'DATETIME' THEN CONCAT(
                "CAST(TIMESTAMP_ADD(",
                "TIMESTAMP(DATE_FROM_UNIX_DATE(S.`", column_name, "`.date)),",
                "INTERVAL CAST(S.`", column_name, "`.time AS INT64) MICROSECOND) AS DATETIME)"
            )
            WHEN data_type = 'STRING' THEN
                CONCAT('TRIM(CAST(S.`', column_name, '` AS STRING))')
            WHEN data_type = 'DATE' THEN
                CONCAT('DATE_FROM_UNIX_DATE(S.`', column_name, '`)')
            ELSE
                CONCAT('S.`', column_name, '`')
        END
    )
    FROM `prj-drgfly-prod-sp-01.bq_ds_prod_euw2_oceania_krillin_silver.INFORMATION_SCHEMA.COLUMNS`
    WHERE table_name  = SPLIT(target_table, '.')[OFFSET(2)]
    AND   column_name != 'ingestion_time'
);

-- Build src-aliased version for MERGE INSERT VALUES
-- S.` → src.` so the MERGE INSERT VALUES clause references the correct alias
SET src_insert_values = REPLACE(insert_values, 'S.`', 'src.`');

-- ============================================================
-- STEP 7 — Bronze scan → session TEMP TABLE
-- Filtered to DELETE change types only at scan time.
-- Prefix temp_del_ avoids collision with silver SP temp table.
-- ============================================================
SET temp_table_sql = FORMAT("""
CREATE OR REPLACE TEMP TABLE %s
AS
WITH filtered AS (
  SELECT
    payload.*,
    source_metadata.change_type,
    source_metadata.lsn,
    source_metadata.replication_index,
    source_metadata.is_deleted,
    sort_keys,
    source_timestamp,
    TIMESTAMP_MILLIS(read_timestamp) AS read_ts
  FROM `%s`
  WHERE TIMESTAMP_MILLIS(read_timestamp) > TIMESTAMP('%s')
  AND   TIMESTAMP_MILLIS(read_timestamp) <= TIMESTAMP('%s')
  -- NO change_type filter here — include ALL event types so dedup
  -- correctly handles UPDATE-DELETE + UPDATE-INSERT pairs.
  -- A record whose final state (highest LSN) is UPDATE-INSERT is
  -- correctly excluded below — it was an UPDATE not a DELETE.
),
deduped AS (
  SELECT * EXCEPT(row_num)
  FROM (
    SELECT *,
      ROW_NUMBER() OVER(
        PARTITION BY %s
          ORDER BY
          read_ts   DESC NULLS LAST,
          lsn       DESC NULLS LAST,
          sort_keys[SAFE_OFFSET(0)].long_value DESC,
          sort_keys[SAFE_OFFSET(1)].long_value DESC,
          sort_keys[SAFE_OFFSET(2)].long_value DESC,
          sort_keys[SAFE_OFFSET(3)].long_value DESC,
          sort_keys[SAFE_OFFSET(4)].long_value DESC
      ) AS row_num
    FROM filtered
  )
  WHERE row_num = 1
)
-- Filter to DELETE types AFTER dedup — matches silver SP dedup behaviour
SELECT * FROM deduped
WHERE change_type IN ('DELETE','UPDATE-DELETE','INSERT-DELETE')
""",
  fq_temp_table,
  REPLACE(source_table, '`', ''),
  CAST(last_read_ts AS STRING),
  CAST(max_batch_ts AS STRING),
  partition_list
);

EXECUTE IMMEDIATE temp_table_sql;

-- ============================================================
-- STEP 8 — Set shared ingestion timestamp
-- ============================================================
SET v_ingestion_time = CURRENT_TIMESTAMP();

-- ============================================================
-- STEP 9 — Build gate expressions
-- ============================================================

-- ── Gate 1: filter SQL ───────────────────────────────────────
-- ALL filter cols CAST to STRING before IN comparison.
-- This handles INT64, STRING, FLOAT64, BOOL uniformly.
-- JSON values are always stored as strings so CAST(col AS STRING)
-- always produces a comparable value regardless of col type.
-- Dot-prefix col (P.CountryID) → CAST(P.CountryID AS STRING)
-- Plain col (CountryID)        → CAST(S.`CountryID` AS STRING)
-- Empty / absent filters array → cfg_filter_sql = "TRUE"
SET cfg_filter_sql = (
  SELECT IFNULL(
    STRING_AGG(
      CONCAT(
        CASE
          WHEN STRPOS(JSON_VALUE(f, '$.col'), '.') > 0
          THEN CONCAT("CAST(", JSON_VALUE(f, '$.col'), " AS STRING)")
          ELSE CONCAT("CAST(S.`", JSON_VALUE(f, '$.col'), "` AS STRING)")
        END,
        " IN (",
        (
          SELECT STRING_AGG(CONCAT("'", JSON_VALUE(v, '$'), "'"), ', ')
          FROM UNNEST(JSON_QUERY_ARRAY(f, '$.values')) AS v
        ),
        ")"
      ),
      " AND "
    ),
    "TRUE"
  )
  FROM UNNEST(JSON_QUERY_ARRAY(retention_config, '$.filters')) AS f
);

-- ── Lookup subject + parent join ─────────────────────────────
-- PATH B: parent_lookup defined → LEFT JOIN live parent silver
-- PATH A: lookup_col on child record directly
-- NULL:   no lookup → retention_case = NULL → all records dropped at Gate 2
IF cfg_parent_table IS NOT NULL THEN

  EXECUTE IMMEDIATE FORMAT(
    """SELECT IFNULL(
         (SELECT data_type
          FROM `%s.%s.INFORMATION_SCHEMA.COLUMNS`
          WHERE table_name         = '%s'
          AND   UPPER(column_name) = UPPER('%s')
          LIMIT 1),
         'STRING')""",
    SPLIT(cfg_parent_table, '.')[SAFE_OFFSET(0)],
    SPLIT(cfg_parent_table, '.')[SAFE_OFFSET(1)],
    SPLIT(cfg_parent_table, '.')[SAFE_OFFSET(2)],
    REGEXP_EXTRACT(cfg_parent_lookup_col, r'[.](.+)$')
  ) INTO cfg_lookup_col_type;

  SET cfg_lookup_subject = CASE
    WHEN UPPER(cfg_lookup_col_type) = 'STRING'
    THEN cfg_parent_lookup_col
    ELSE CONCAT("CAST(", cfg_parent_lookup_col, " AS STRING)")
  END;

  SET cfg_parent_join_sql = CONCAT(
    "LEFT JOIN `", cfg_parent_table, "` P ON ", cfg_parent_join_on
  );

ELSEIF cfg_lookup_col IS NOT NULL THEN

  EXECUTE IMMEDIATE FORMAT(
    """SELECT IFNULL(
         (SELECT data_type
          FROM `%s.%s.INFORMATION_SCHEMA.COLUMNS`
          WHERE table_name         = '%s'
          AND   UPPER(column_name) = UPPER('%s')
          LIMIT 1),
         'STRING')""",
    SPLIT(target_table, '.')[OFFSET(0)],
    SPLIT(target_table, '.')[OFFSET(1)],
    SPLIT(target_table, '.')[OFFSET(2)],
    cfg_lookup_col
  ) INTO cfg_lookup_col_type;

  SET cfg_lookup_subject = CASE
    WHEN UPPER(cfg_lookup_col_type) = 'STRING'
    THEN CONCAT("S.`", cfg_lookup_col, "`")
    ELSE CONCAT("CAST(S.`", cfg_lookup_col, "` AS STRING)")
  END;

  SET cfg_parent_join_sql = "";

ELSE
  SET cfg_lookup_subject  = "NULL";
  SET cfg_parent_join_sql = "";
END IF;

-- ── Gate 2: retention CASE expression ────────────────────────
-- Builds: CAST(CASE <lookup_subject> WHEN 'key' THEN days ... END AS INT64)
-- No ELSE when no "default" key → unmatched values = NULL → dropped at Gate 2
IF cfg_lookup_subject != "NULL" THEN
  SET cfg_retention_case = (
    WITH kv AS (
      SELECT
        STRING_AGG(
          CASE WHEN kv_key = 'default' THEN NULL
               ELSE CONCAT("WHEN '", kv_key, "' THEN ", kv_val)
          END,
          " " ORDER BY kv_key
        ) AS when_clauses,
        MAX(CASE WHEN kv_key = 'default' THEN kv_val END) AS default_val
      FROM (
        SELECT
          REGEXP_EXTRACT(pair, r'^"([^"]+)"') AS kv_key,
          REGEXP_EXTRACT(pair, r':\s*(\d+)')  AS kv_val
        FROM UNNEST(
          REGEXP_EXTRACT_ALL(
            TO_JSON_STRING(JSON_QUERY(retention_config, '$.retention.periods')),
            r'"[^"]+"\s*:\s*\d+'
          )
        ) AS pair
      )
    )
    SELECT CONCAT(
      "CAST(CASE ", cfg_lookup_subject, " ",
      IFNULL(when_clauses, ""),
      " ",
      CASE WHEN default_val IS NOT NULL
           THEN CONCAT("ELSE ", default_val, " ")
           ELSE ""
      END,
      "END AS INT64)"
    )
    FROM kv
  );
ELSE
  -- No lookup_col and no parent_lookup configured.
  -- Check if a "default" period exists in the periods map.
  -- If yes → use it as a constant (no CASE expression needed).
  --   e.g. "default": 1095 → cfg_retention_case = "CAST(1095 AS INT64)"
  --   Gate 2: CAST(1095 AS INT64) IS NOT NULL → always TRUE → all records pass
  -- If no → cfg_retention_case = "NULL" → Gate 2 drops all records.
  --   This covers misconfigured tables with no period at all.
  SET cfg_default_period = JSON_VALUE(retention_config, '$.retention.periods.default');

  IF cfg_default_period IS NOT NULL THEN
    SET cfg_retention_case = CONCAT("CAST(", cfg_default_period, " AS INT64)");
  ELSE
    SET cfg_retention_case = "NULL";
  END IF;
END IF;

-- ── Gate 3: days_since expression ────────────────────────────
-- Priority:
--   1. cfg_parent_archive_date_col — date on parent alias P
--      already silver-typed — no STRUCT unwrap needed
--   2. cfg_archive_date_col — date on child record S
--      type-detected from silver INFORMATION_SCHEMA
--   3. Neither → days_since = NULL → is_deleted=TRUE for all
IF cfg_parent_archive_date_col IS NOT NULL THEN

  SET days_since_sql = CONCAT(
    "DATE_DIFF(CURRENT_DATE(), EXTRACT(DATE FROM CAST(",
    cfg_parent_archive_date_col, " AS TIMESTAMP)), DAY)"
  );

ELSEIF cfg_archive_date_col IS NOT NULL THEN

  EXECUTE IMMEDIATE FORMAT(
    """SELECT IFNULL(
         (SELECT data_type
          FROM `%s.%s.INFORMATION_SCHEMA.COLUMNS`
          WHERE table_name         = '%s'
          AND   UPPER(column_name) = UPPER('%s')
          LIMIT 1),
         'UNKNOWN')""",
    SPLIT(target_table, '.')[OFFSET(0)],
    SPLIT(target_table, '.')[OFFSET(1)],
    SPLIT(target_table, '.')[OFFSET(2)],
    cfg_archive_date_col
  ) INTO cfg_archive_col_type;

  SET days_since_sql = CASE
    WHEN UPPER(cfg_archive_col_type) = 'DATETIME'
    THEN CONCAT(
      "DATE_DIFF(CURRENT_DATE(), DATE_FROM_UNIX_DATE(S.`",
      cfg_archive_date_col, "`.date), DAY)"
    )
    WHEN UPPER(cfg_archive_col_type) = 'DATE'
    THEN CONCAT(
      "DATE_DIFF(CURRENT_DATE(), DATE_FROM_UNIX_DATE(S.`",
      cfg_archive_date_col, "`), DAY)"
    )
    ELSE CONCAT(
      "DATE_DIFF(CURRENT_DATE(), EXTRACT(DATE FROM CAST(S.`",
      cfg_archive_date_col, "` AS TIMESTAMP)), DAY)"
    )
  END;

ELSE
  SET days_since_sql = "NULL";
END IF;

-- ============================================================
-- STEP 10 — MERGE into del_ table
--
-- ALIAS STRATEGY (fixes "Unrecognized name: S" error):
--   Inside classified CTE:
--     S = temp table alias — used in insert_values and days_since_sql
--   Outer SELECT of USING block:
--     column_list used (bare col names) — S alias no longer in scope here
--   MERGE INSERT VALUES:
--     src_insert_values used (src.`col`) — src is the USING alias
--   MERGE ON condition:
--     TD = del_ table target alias
--     src = USING block alias
-- ============================================================
SET del_merge_sql = FORMAT("""
MERGE `%s.%s.%s` TD
USING (
  WITH classified AS (
    SELECT
      S.*,
      (%s) AS retention_days,
      %s   AS days_since
    FROM %s AS S
    %s
    WHERE %s
    AND (%s) IS NOT NULL
  )
  SELECT
    %s,
    CASE
      WHEN days_since IS NULL           THEN TRUE
      WHEN days_since <= retention_days THEN TRUE
      ELSE FALSE
    END AS is_deleted,
    CASE
      WHEN days_since IS NOT NULL
       AND days_since > retention_days  THEN TRUE
      ELSE FALSE
    END AS is_archived,
    TIMESTAMP('%s') AS ingestion_time
  FROM classified
) AS src
ON %s
WHEN NOT MATCHED THEN
  INSERT (%s, is_deleted, is_archived, ingestion_time)
  VALUES (%s, src.is_deleted, src.is_archived, src.ingestion_time)
""",
  -- MERGE target
  SPLIT(target_table, '.')[OFFSET(0)],
  cfg_del_dataset,
  cfg_del_table,
  -- classified CTE: retention_days, days_since, temp table, parent join
  cfg_retention_case,
  days_since_sql,
  fq_temp_table,
  cfg_parent_join_sql,
  -- Gate 1 WHERE
  cfg_filter_sql,
  -- Gate 2 WHERE
  cfg_retention_case,
  -- outer SELECT: column_list (bare col names from classified — no S alias)
  column_list,
  -- ingestion_time
  CAST(v_ingestion_time AS STRING),
  -- MERGE ON: TD vs src
  merge_on_condition,
  -- INSERT column list
  column_list,
  -- INSERT values: src_insert_values (src.`col` not S.`col`)
  src_insert_values
);

EXECUTE IMMEDIATE del_merge_sql;

-- ============================================================
-- STEP 11 — Capture row count and return to DAG
-- ============================================================
SET last_job = @@last_job_id;

EXECUTE IMMEDIATE FORMAT("""
  SELECT dml_statistics.inserted_row_count
  FROM `region-europe-west2`.INFORMATION_SCHEMA.JOBS_BY_PROJECT
  WHERE job_id     = '%s'
  AND   project_id = 'prj-drgfly-prod-sp-01'
""", last_job)
INTO del_rows_inserted;

SELECT del_rows_inserted AS del_inserted;

END