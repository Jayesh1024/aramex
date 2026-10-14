# gcp_repo

GCP data platform. One repository, two long-lived branches, six sources.
This repository currently contains **Oceania only**; the other five sources are
migrated the same way.

| | |
|---|---|
| Standard | `GCP Data Platform: Repository, Branching and Naming Standard` v2 |
| Branches | `dev` → `data-dev`, `prod` → `data-prod` |
| Working branches | `feature/*`, `bugfix/*`, `chore/*`, `docs/*` from `dev`; `hotfix/*` from `prod` |

## Layout

```
gcp_repo/
├── README.md · CODEOWNERS · .gitignore
├── docs/
│   ├── architecture.md
│   ├── ci-cd-flow.md
│   ├── migration-notes-oceania.md
│   ├── tables-oceania.md
│   ├── table-plan-oceania.csv
│   ├── migration-map-oceania.csv
│   ├── object-name-map-oceania.csv
│   ├── views-source-layer-oceania.csv
│   └── sources/oceania.md
├── tools/                   repository utilities
├── plugins/common/          shared Python for the DAGs
├── .github/workflows/       ci-feature-validation.yml · cd-environment-deployment.yml
└── sources/oceania/         config · dags · dataflow · bq
```

## Golden rule

Code is promoted, never copied. A change is written once, validated in `dev`,
and the same commit is released to `prod`. Only infrastructure variables differ
between environments.

## Start here

- What moved where, and why → [`docs/migration-notes-oceania.md`](docs/migration-notes-oceania.md)
- Every old path → new path → [`docs/migration-map-oceania.csv`](docs/migration-map-oceania.csv)
- File name → real BigQuery object name → [`docs/object-name-map-oceania.csv`](docs/object-name-map-oceania.csv)
- Which layer each view reads from → [`docs/views-source-layer-oceania.csv`](docs/views-source-layer-oceania.csv)
- The Oceania source → [`sources/oceania/README.md`](sources/oceania/README.md)

**Before the first deployment**, read the open items in the migration notes.
The SQL still hardcodes production project and dataset names, the CI/CD
workflows are scaffolds with `TODO` steps, and file names now follow §6.6 while
the object names inside the files are unchanged.
