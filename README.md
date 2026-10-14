# Oceania data platform

Walkthrough of how this repository runs. Read top to bottom the first time.

---

## 1. What this is

A BigQuery data platform for Oceania, orchestrated by Cloud Composer (Airflow),
migrated from a SQL Server + SSIS estate. Data moves:

```
source databases  ->  GCS  ->  bronze (external tables)  ->  silver  ->  gold
                                     [ the sync ]          [ the SSIS DAGs ]
```

Three source servers feed the platform — **goku**, **krillin**, **vegeta** —
each with its own GCS bucket, bronze dataset and silver dataset. Gold is a
single data-vault-plus-dimensional model built on top of all three.

| Layer | Dataset | Built by |
|---|---|---|
| bronze | `bq_ds_prod_euw2_oceania_<source>_bronze` | external tables over GCS |
| silver | `bq_ds_prod_euw2_oceania_<source>_silver` | the sync DAGs (§3) |
| gold | `bq_ds_prod_euw2_oceania_cube_gold_1` | the gold DAGs (§4) |
| procedures | `bq_ds_prod_euw2_store_procedure` | every stored procedure lives here |

Everything runs in `europe-west2` under the connection
`oceania_target_sa_connection`.

---

## 2. How Airflow is wired

### Deployment path matters

DAG files import helpers as `from Oceania.utils.getValue import ...`. That means
`dags/` is synced into the Composer bucket **under a folder called `Oceania`**:

```
gs://<composer-bucket>/dags/Oceania/     <-  this repo's dags/
```

Sync it anywhere else and every DAG fails to import. `dags/.airflowignore`
keeps `utils/` out of DAG parsing — those are plain Python modules, not DAGs.

### The two families of DAG

```
dags/
├── silver/          the sync. Config-driven, 6 DAGs, hourly.
│   ├── incremental/ goku.py · krillin.py · vegeta.py
│   └── historical/  goku.py · krillin.py · vegeta.py
└── gold/            the SSIS migration. One DAG per former SSIS package.
    ├── incremental/ 27 DAGs
    └── historical/  17 DAGs
```

They are built on completely different principles, which is the single most
important thing to understand here:

| | silver (the sync) | gold (SSIS DAGs) |
|---|---|---|
| Structure | one DAG per source, tasks generated from a metadata table | one DAG per business entity, tasks hand-written |
| Adding a table | insert a config row — no code change | write a new DAG |
| Trigger | own schedule, hourly | almost all `schedule=None`, triggered by LoadControl |
| Task shape | dynamic task mapping (`.expand`) | fixed `TaskGroup`s of `BigQueryInsertJobOperator` |

### Where state lives

Nothing is stored in Airflow. Three BigQuery tables carry all pipeline state:

| Table | Role |
|---|---|
| `bq_tb_oceania_incremental_table_metadata` | silver config + per-table watermarks |
| `Staging_LoadControl` | gold watermarks — `RecordSource` → `LastValue` |
| `Staging_LoadLog` | run audit — `ProcessId`, start, end, result, row counts |

A `ProcessId` stamps every row written in a run, so any row in gold can be
traced back to the run that produced it.

---

## 3. The sync — bronze to silver

Six DAGs, one per source per mode. Incremental runs hourly:

| DAG | Schedule |
|---|---|
| `hourly_dag_oceania_goku_incremental_upsert` | `30 * * * *` |
| `hourly_dag_oceania_krillin_incremental_upsert` | `30 * * * *` |
| `hourly_dag_oceania_vegeta_incremental_upsert` | `50 * * * *` |

### Flow

```
start
  └─ fetch_config                           read the metadata table
       └─ check_and_create_external_table   (mapped, one task per table)
            └─ [ del_order_1 .. del_order_N ]   (only if configured)
                 └─ merge_silver            (mapped)
                      └─ audit_silver       (mapped, trigger_rule=all_done)
                           └─ end
```

**`fetch_config`** queries the metadata table for `is_active = TRUE` rows
matching this source, and returns one config per table: source and target
table, primary key, `last_processed_read_timestamp`, GCS path and watermark.

**`check_and_create_external_table`** builds the bronze external table over the
GCS files newer than the watermark. Finds nothing new → returns `None` → every
downstream task for that table short-circuits as `skipped`. This is why a quiet
hour shows a lot of skipped mapped tasks; that is normal, not a failure.

**`del_order_*`** task groups only exist when tables are configured with
`execution_phase = 'DEL+SILVER'`. They call the deletion/archival procedure in
dependency order so parent deletes land before children. `MAX_DEL_ORDER` is read
**at DAG parse time**, so after changing `del_execution_order` in config you
wait for the next parse cycle before the task groups appear.

**`merge_silver`** calls
`sp_oceania_merge_bronze_to_silver_<source>(source_table, target_table, max_batch_ts)`
— an upsert on the configured primary key.

**`audit_silver`** writes the outcome and advances the watermark. It runs with
`trigger_rule="all_done"`, so a failed merge is still recorded.

### Adding a table to the sync

Insert a row in the metadata table. No code change, no deployment. Set
`is_active`, the bronze/silver dataset and table names, `primary_key`,
`bronze_gcs_path`, and `execution_phase` if deletes need ordering.

---

## 4. Gold — the SSIS DAGs

Each former SSIS package became one DAG, still carrying its original name:
`dag_id="ssis_skeleton_hub_customer"`, `ssis_skeleton_loadcontrol`, and so on.
File names follow the repo convention; **`dag_id`s deliberately do not**, to
preserve task history from before the migration.

### LoadControl is the entry point

```
package_get_next_processid        MAX(ProcessId)+1 from Staging_LoadLog
  └─ package_reserve_processid    CALL Staging_SaveLog  (claims the id)
       └─ tg_package_load_hub_tables
            HUB_CF · HUB_Customer · HUB_Product · HUB_RF ·
            HUB_ScanStatus · HUB_ServiceItem   (parallel, full reload)
            then HUB_Invoice · HUB_Label · HUB_ServiceCon
            └─ tg_package_load_dim_tables
                 dbo_Load_Dim_Label, ...
```

The allocated `process_id` is passed down with `conf={"process_id": ...}`, and
each child reads it as `dag_run.conf.get('process_id', params.process_id)` — so
a child run manually without a parent falls back to its own default and does not
collide with a real LoadControl run.

### Inside a child DAG

Every one follows the same two-stage shape. Taking `hub_customer`:

```
tg_package_staging                          tg_package_final
  truncate Staging_CustomerLinks_Stg          CALL dv_Load_HUB_Customer(pid, 'FMS_Customer')
    CALL sp_load_Staging_CustomerLinks_Stg         ↓
  truncate Staging_FMS_Customer_Stg           CALL dv_Load_SAT_Customer(pid, 'FMS_Customer')
    CALL sp_load_Staging_FMS_Customer_Stg
  truncate Staging_IFSCustomers_Stg           CALL dv_Load_SAL_Customer(pid, 'CustomerLinks')
    CALL sp_load_Staging_IFSCustomers_Stg
  truncate Staging_tblCustomer_Stg
    CALL sp_load_Staging_tblCustomer_Stg
```

**Stage 1 — staging.** Truncate the `Staging_*_Stg` table, then call
`sp_load_Staging_*_Stg` to refill it from silver. Truncate/load pairs run in
parallel with each other.

**Stage 2 — final.** Call the vault loaders (`dv_Load_HUB_*`, `dv_Load_SAT_*`,
`dv_Load_LNK_*`) or the dimensional loaders (`dbo_Load_*`), passing `ProcessId`
and `RecordSource`.

Staging tables are scratch. They are truncated at the start of every run, so
their contents between runs mean nothing.

### Watermarks

Incremental gold procedures read their high-water mark from `Staging_LoadControl`
via `Staging_Get_LastValue(RecordSource)` — surfaced in Python as
`getValue.get_last_value()`. The procedure processes rows past that mark and
calls `Staging_Set_LastValue` to advance it.

`ProcessId` allocation has several variants, all in `dags/utils/getValue.py`:

| Function | Used by | Range |
|---|---|---|
| `get_next_process_id` | LoadControl | positive, ascending |
| `allocate_dashboard_processid` | Fact_KPI dashboards | negative, from -30000 |
| `allocate_negative_sentinel_processid` | Interim_*, HUB_ZenTickets | negative, below -99999 |
| `get_max_process_id` | LNK_RuralOnForwards | reuses the current max |

The negative ranges keep side-channel loads from consuming ids in the main
sequence. Don't "simplify" them.

### Historical DAGs

`dags/gold/historical/` mirrors the incremental set for backfills. Same
structure, wider date windows, run on demand. Several gold procedures exist in
`_incr` / `_hist` pairs for this reason.

---

## 5. Initial load — run once, and only on a full gold rebuild

`bq/gold/initial_load/` is **not** part of any schedule and no DAG calls it.

It is the one-time seed that populates gold before the incremental pipeline
takes over. Two kinds of content:

**Reference data** (`dbo/`, `dv/`) — SLA matrices, KPI codes, customer and
product groupings, depot groupings. Static business data the daily pipeline
reads but never writes.

**Migration backfill** (`dv/tbl_oceania_hub_cf_seed.sql` and similar) — these
read from `prj-drgfly-prod-sp-01.validation_results.*_sqlserver`, the landed
copy of the old SQL Server warehouse, and insert history into the vault. They
exist to carry pre-migration history across.

**`staging/tbl_oceania_source_config_seed.sql`** seeds `Staging_LoadControl`
with the starting watermark for every `RecordSource`. Without it the first
incremental run has no high-water mark to read.

### When to run it

Only when gold is being rebuilt from empty — a new environment, or a full
reload after a model change that invalidates existing data.

### When not to

Any other time. These scripts are bare `INSERT` statements with no guard, no
merge and no idempotency. Running them against a populated gold duplicates
reference data and corrupts the vault. `Staging_LoadControl` in particular would
be reset, causing the next incremental run to reprocess from the beginning.

### Order

```
1.  bq/gold/tables/                 create the tables
2.  bq/gold/functions/              dbo_GetHashKey — the seeds depend on it
3.  bq/gold/initial_load/staging/   Staging_LoadControl watermarks
4.  bq/gold/initial_load/dbo/       reference data
5.  bq/gold/initial_load/dv/        vault backfill from validation_results
6.  bq/gold/initial_load/misc/      script_oceania_dim_time.sql (date dimension)
7.  bq/gold/views/ · materialized_views/ · stored_procedures/
8.  unpause the DAGs
```

Steps 3–6 are the once-only part.

---

## 6. A day in the life

```
00:30, 01:30, ...  silver incremental (goku, krillin) — hourly
00:50, 01:50, ...  silver incremental (vegeta)        — hourly
01:00 NZ           ssis_skeleton_loadcontrol fires
                     allocates ProcessId
                     triggers the HUB DAGs
                       each truncates its staging tables,
                       refills them from silver,
                       loads hubs, satellites and links
                     triggers the Dim DAGs
                   Staging_LoadLog records the outcome
```

---

## 7. Repository layout

```
dags/
├── .airflowignore
├── utils/                    shared helpers (not parsed as DAGs)
│   ├── getValue.py           watermark and ProcessId allocation
│   ├── run_sql_bq.py · bq_env.py · callbacks.py
│   └── utils_slv_inc.py · utils_slv_hist.py    the sync engine
├── gold/{incremental,historical}/
└── silver/{incremental,historical}/

bq/
├── silver/
│   ├── tables/{goku,krillin,vegeta}/<schema>/
│   └── views/ · stored_procedures/ · operational/
└── gold/
    ├── tables/<schema>/            dbo · dv · staging · working · interim_staging · audit · config · misc
    ├── initial_load/<schema>/      ONE-TIME ONLY (§5)
    ├── stored_procedures/
    │   ├── incremental/<schema>/
    │   └── historical/<schema>/
    ├── views/{src_silver,src_gold}/<schema>/
    ├── materialized_views/<schema>/
    ├── functions/
    └── operational/{audit,config}/

dataflow/historical/          reserved; no template yet
docs/                         architecture, CI/CD, drift reports, migration maps
.github/workflows/            CI and CD
```

Folders under each layer are **dataset prefixes**, not arbitrary groupings:
`dv_*` is the data vault, `dbo_*` the dimensional layer, `Staging_*` the scratch
tables, `working_*` ad-hoc, `rpt_*` reporting procedures. `views/` splits by
whether the view reads from silver or from gold.

---

## 8. Things that will catch you out

**File names and object names differ.** `sp_gold_oceania_hub_customer.sql`
contains `CREATE PROCEDURE ... dv_Load_HUB_Customer`. File names follow the
naming standard; the objects keep their production names. Use
`docs/object-name-map-oceania.csv` to go between them.

**Production has been edited directly.** Several procedures were changed in
BigQuery without going through Git. See `docs/sp-drift-oceania.md`. Before
editing any procedure, check it there.

**Everything is hardcoded to production.** Every SQL file embeds
`prj-drgfly-prod-sp-01` and `bq_ds_prod_euw2_*`. The same commit cannot be
deployed to a dev project until these are parameterised.

**`dag_id`s don't match file names.** Deliberate — renaming them resets task
history.

**Skipped mapped tasks in the silver DAGs are normal.** It means no new files
arrived in GCS for that table.

**Hash keys must go through `dbo_GetHashKey`.** It is SHA1 over an
`UPPER`/`TRIM`-normalised business key. Anything computing hashes another way
produces keys that will not join. At least one procedure currently does
(`dv_Load_LNK_RuralOnforwards`, see the drift report).