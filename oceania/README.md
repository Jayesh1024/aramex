# Oceania

| Item | Value |
|---|---|
| Repository path | `gcp_repo/sources/oceania/` |
| Abbreviation | `oceania` |
| Pattern | Incremental and Historical kept separate |
| BigQuery location | `europe-west2` |
| Airflow connection | `oceania_target_sa_connection` |
| Airflow variables | `PROJECT_ID`, `SP_DATASET_ID`, `TARGET_DATASET_ID` |
| Source document | `docs/sources/oceania.md` |

> **File names follow §6. Object names inside the files are unchanged.**
> No SQL or Python content was edited, so every file name now differs from the
> object it creates. `docs/object-name-map-oceania.csv` maps file name to real
> object name. See `docs/migration-notes-oceania.md`.

## Layout

```
sources/oceania/
├── README.md
├── config/              variables.json · connections.json · pypi_packages.txt
├── dags/
│   ├── .airflowignore
│   ├── incremental/     28 DAGs + utils/
│   ├── historical/      17 DAGs + utils/
│   └── _sandbox/        not parsed by Airflow
├── dataflow/historical/ reserved, no template yet
└── bq/
    ├── operational/     config · audit · maintenance
    ├── bronze/          empty
    ├── silver/          empty
    └── gold/            tables · views · materialized_views
                         stored_procedures · functions · manual_load

bq/gold/views/
├── src_silver/<dataset>/   view reads from the silver datasets
└── src_gold/<dataset>/     view reads from gold
```

## Schema foldering

Inside each gold folder, objects are grouped by the dataset prefix they carry:

| Folder | Meaning |
|---|---|
| `dbo/` | Dimensional and fact layer (`dbo_*`) |
| `dv/` | Data vault — hubs, links, satellites (`dv_*`) |
| `staging/` | Staging loads (`Staging_*`, `sp_load_Staging_*`) |
| `interim_staging/` | Interim staging (`InterimStaging_*`) |
| `rpt/` | Reporting procedures (`rpt_*`) |
| `working/` | Working / scratch objects (`working_*`) |
| `misc/` | Objects carrying no dataset prefix — see the open items |

`HUB_`, `LNK_`, `SAT_` and `SAL_` are data-vault entity types, not datasets, so
they are kept in the file name rather than used as folders.

Views carry one extra level above the dataset folder, recording which layer the
view reads from. Every view is created in the gold dataset either way; the split
says where its input comes from:

```
bq/gold/views/src_silver/dbo/vw_oceania_payzone_agents.sql
bq/gold/views/src_gold/dbo/vw_oceania_dim_truck.sql
```

## BigQuery inventory

493 SQL files (321 from the code export, 172 table DDLs), classified by the object each one actually creates.

| Folder | Files |
|---|---:|
| `bq/operational/config/` | 6 |
| `bq/operational/audit/` | 3 |
| `bq/operational/maintenance/` | 1 |
| `bq/gold/views/src_silver/` dbo · dv | 21 · 2 |
| `bq/gold/views/src_gold/` dbo · dv · working · staging | 53 · 8 · 3 · 2 |
| `bq/gold/materialized_views/dv` · `misc` | 9 · 1 |
| `bq/gold/tables/` dv · staging · dbo · working · interim_staging · misc | 52 · 61 · 29 · 26 · 2 · 2 *(pending DDL)* |
| `bq/gold/functions/` | 1 |
| `bq/gold/stored_procedures/incremental/` dv · staging · dbo · rpt · interim_staging · working · misc | 66 · 61 · 15 · 6 · 3 · 1 · 1 |
| `bq/gold/stored_procedures/historical/` staging · dv · dbo · interim_staging | 28 · 5 · 2 · 2 |
| `bq/gold/manual_load/dbo` · `dv` · `misc` | 16 · 4 · 1 |

`bronze/` and `silver/` are empty placeholders. Every object in this export
writes to `bq_ds_*_oceania_cube_gold_1` or `bq_ds_*_store_procedure`; the silver
datasets are read from but populated upstream, and no external tables exist.

## Naming applied

| Object | File name | Example |
|---|---|---|
| Gold table | `tbl_oceania_<subject>` | `dv/tbl_oceania_sat_address.sql` |
| Gold procedure | `sp_gold_oceania_<subject>` | `sp_gold_oceania_hub_customer.sql` |
| Gold view | `vw_oceania_<subject>` | `src_gold/dbo/vw_oceania_dim_truck.sql` |
| Gold materialized view | `mv_oceania_<subject>` | `mv_oceania_sat_fl_zones.sql` |
| Gold function | `fn_oceania_<name>` | `fn_oceania_get_hash_key.sql` |
| Operational procedure | `sp_oceania_<subject>` | `sp_oceania_save_load_audit.sql` |
| Operational config | `tbl_oceania_source_config_seed` | — |
| Reference-data seed | `tbl_oceania_<subject>_seed` | `tbl_oceania_kpi_rate_seed.sql` |
| Standalone script | `script_oceania_<name>` | `script_oceania_dim_time.sql` |
| DAG | `dag_oceania_<mode>_<name>.py` | `dag_oceania_incremental_hub_customer.py` |

## Deployment order

`operational` → `bronze` → `silver` → `gold`, and within gold:
`tables` → `views` → `materialized_views` → `functions` → `stored_procedures`.
