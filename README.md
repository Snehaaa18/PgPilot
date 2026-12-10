# PgPilot

**A data engineering assistant that uses statistics to tell you whether your data can be trusted, and proves it.**

PgPilot is for organizations that have data but no data experts. It brings their data in, explains it in plain language, keeps it clean and monitored, and backs every finding and every fix with statistical evidence instead of guesswork. You talk to it through Claude.

> **Status:** early development. The project is being built one ticket at a time, and nothing runs yet. This README will grow as each part lands.

## What it does

PgPilot follows four steps: **ingest, understand, monitor, prove.**

| Step | What you get |
|---|---|
| **Ingest** | Messy CSV, Excel and database tables become clean, typed tables. PgPilot proposes the schema and you approve it. |
| **Understand** | A plain-language profile of every table: what each column holds, what is missing, which columns are IDs and how tables link. |
| **Monitor** | Checks on every run for missing or late data, unusual values, near-duplicate records, and values that drift over time, with false alarms kept under control. |
| **Prove** | When you change the data or the pipeline, PgPilot shows how much your key numbers moved, with an honest range. For example: "Removing duplicates lowered reported revenue by 3.1% (95% interval 2.6 to 3.7%)." |

Every change is planned, rehearsed on a copy, and applied only after a person approves it. Personal data is masked before anything reaches the AI.

## Getting started

You need [Docker](https://docs.docker.com/get-docker/) and [uv](https://docs.astral.sh/uv/).

```bash
cp .env.example .env        # then change POSTGRES_PASSWORD
docker compose up -d        # starts Postgres 16
docker compose ps           # wait until it says "healthy"
uv sync                     # installs Python 3.12 and dependencies
```

The database has four schemas: `raw` (data as it arrived), `staging` (cleaned), `marts` (ready to report on) and `pgpilot` (PgPilot's own records). Schemas are created on the first start. To start over from an empty database, run `docker compose down -v`.
