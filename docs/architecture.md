# Architecture

Every source follows the same path. Repository folders mirror the architecture,
so where code lives tells the reader which layer it belongs to.

| Layer | Repo folder | Technology | Purpose |
|---|---|---|---|
| Orchestration | `dags/` | Cloud Composer (Airflow) | Schedules and sequences each run |
| Processing | `dataflow/` | Dataflow Flex Template (Apache Beam) | Extracts source data and lands it for bronze |
| Operational | `bq/operational/` | BigQuery | Source configuration and load audit |
| Bronze | `bq/bronze/` | BigQuery external tables | Raw data as received |
| Silver | `bq/silver/` | BigQuery tables and procedures | Cleansed and merged data |
| Gold | `bq/gold/` | Tables, views, materialized views, procedures, functions | Business-ready data |

## Oceania as built

Oceania keeps incremental and historical as separate processes end to end: two
sets of DAGs, two sets of stored procedures. The export contained no Dataflow
code and no bronze or silver DDL — everything lands in gold through stored
procedures that read the silver datasets directly. See
`docs/migration-notes-oceania.md`.

## Deployment order

`operational` → `bronze` → `silver` → `gold`. Within gold:
`tables` → `views` → `materialized_views` → `functions` → `stored_procedures`.

## Foldering by dataset prefix

Within a layer, objects are grouped by the dataset prefix they carry, so the
path states both the medallion layer and the dataset:

```
bq/gold/stored_procedures/incremental/dv/   dv_*    data vault
bq/gold/stored_procedures/incremental/dbo/  dbo_*   dimensions and facts
bq/gold/views/src_gold/staging/             Staging_*
bq/gold/views/src_gold/working/             working_*
```

Views add one level above the dataset folder — `src_silver/` or `src_gold/` —
recording which layer the view reads from. The view itself is always created in
the gold dataset; the split makes the lineage visible from the path, and makes
it obvious which views break if a silver dataset changes shape.

`HUB_`, `LNK_`, `SAT_` and `SAL_` are data-vault entity types rather than
datasets, so they stay in the file name and do not become folders.
