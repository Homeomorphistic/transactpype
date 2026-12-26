# AGENTS.md

## Project
dbt v2 modeling layer for our household transactions, used for budgeting.
Transforms raw Parquet exports into a clean, tested analytical model in a
single DuckDB file (`transactpype.duckdb`). Transform-only: no dashboards.

## Goal
A trusted monthly spending report for the family, with a model solid enough
to build cashflow prediction on later. Layers: staging → intermediate → marts.

## Setup
- dbt v2 installed globally (`dbt`), DuckDB adapter built in; system DuckDB
  driver installed via `dbc` (needed to read Parquet).
- Run from the repo root: `dbt build`, `dbt parse`, etc.

## Layout & data flow
- `landing/` — xlsx/CSV exports (git-ignored)
- `sql/` — loading scripts: landing → `raw/*.parquet` (git-ignored)
- `models/staging/` — views reading `raw/` via dbt external sources
  (`_sources.yaml`, `_staging.yaml` for tests)
- `models/marts/` — `fct_*` / `dim_*`

Sources: `mobile_app` (expenses, incomes, transfers; Polish column headers)
and `legacy_budget` (transactions; Google Sheets export), read with
`read_parquet('raw/*_<table>.parquet')`.

## Conventions
- Model naming: `<layer>_<source>__<entity>` (e.g. `stg_mobile_app__expenses`).
- SQL: lowercase, two CTEs `source` → `staged`; Polish formats normalized in
  SQL (`replace(amount, ',', '.')`, `nullif(trim(...), '')`, `_loaded_at` →
  `loaded_at`).
- Built-in generic tests only (`not_null`, `unique`, `accepted_values`); no
  dbt-utils.
- Never modify files in `landing/` or `raw/`.
