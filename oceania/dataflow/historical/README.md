# Oceania - Dataflow (historical)

The standard reserves this folder for the historical Flex Template
(`main.py`, `pipeline.py`, `requirements.txt`, `Dockerfile`, `metadata.json`).

**No Dataflow code was present in the source export**, so nothing has been
placed here. The historical path in this repository is currently SQL-only:
`dags/historical/` orchestrates the `*_Hist` procedures under
`bq/gold/stored_procedures/historical/`.

Add the Flex Template files here when the historical extract is built, and
delete this note.
