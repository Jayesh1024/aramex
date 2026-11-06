# Oceania

See [`sources/oceania/README.md`](../../sources/oceania/README.md) for the
layout and BigQuery inventory, and
[`../migration-notes-oceania.md`](../migration-notes-oceania.md) for how the
`aramex-dev` export was mapped onto the standard.

## Shape

| | |
|---|---|
| Path | `sources/oceania/` |
| Abbreviation | `oceania` |
| Pattern | Incremental and Historical kept separate |
| DAGs | 28 incremental, 17 historical |
| Gold schema folders | `dbo`, `dv`, `staging`, `interim_staging`, `rpt`, `working`, `misc` |
| View folders | `src_silver/<dataset>/`, `src_gold/<dataset>/` |
| BigQuery objects | 199 procedures, 89 views, 10 materialized views, 1 function, 21 seed scripts, 1 standalone script |
| Location | `europe-west2` |
| Dataflow | none yet |

## Runtime contract

DAGs read three Airflow Variables — `PROJECT_ID`, `SP_DATASET_ID`,
`TARGET_DATASET_ID` — and use one connection, `oceania_target_sa_connection`.
Templates are in `sources/oceania/config/`.

File names follow §6.6; the object names inside the files are unchanged. Use
[`../object-name-map-oceania.csv`](../object-name-map-oceania.csv) to go from
one to the other.

Helper modules sit in `dags/<phase>/utils/` and are imported as
`from Oceania.utils.getValue import ...`. `.airflowignore` keeps `utils/` and
`_sandbox/` out of DAG parsing.
