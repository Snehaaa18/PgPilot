# Decisions

Newest first. Each entry says what was decided, why, and what it rules out.

## 2026-12-10: Kiva is the main demo dataset, Indian CSR data is the second test

**Decided:** Replace Olist with the Kiva microloans dataset from Kaggle as the main demo data. The data feed simulator replays Kiva loans day by day using their posted time. The Indian government's company CSR spending data (csr.gov.in / data.gov.in) is a second real dataset for testing the importer (PG-7) and deduplication (PG-14).

**Why:** We want real data that is hard enough to design PgPilot for real use. Olist has been cleaned a lot already. Kiva has exact timestamps (needed for the simulator, freshness, drift and changepoints), several linked tables, free-text region names that don't match its poverty index table, several currencies, list-valued fields and borrower names to mask. The CSR data has yearly time detail only, so it cannot drive daily monitoring, but it has exactly the messiness a non-expert organization brings: one company spelled many ways, state and district spelling variations, sector names and columns that change between years, and amounts in lakhs and crores. Testing on two unrelated datasets keeps PgPilot from being tuned to one.

**To confirm in PG-2:** Kiva's license terms, and which files and columns we actually get.

**Rules out:** Olist as demo data.

## 2026-12-10: One Postgres database, separate schemas per layer

**Decided:** Postgres 16 runs in Docker Compose. One database, `pgpilot`, holds four schemas: `raw` (data as it arrived), `staging` (cleaned by dbt), `marts` (tested, business-ready) and `pgpilot` (PgPilot's own runs, checks, findings and approvals). Connection settings come from an uncommitted `.env`.

**Why:** Findings must point at the exact table and column they are about, and dbt reads raw and writes staging and marts. Within one database that is a plain cross-schema query. Separate databases would need dblink or foreign data wrappers. Schemas still keep the layers apart, and they get their own permissions, so the read-only role in PG-5 can be granted exactly what it should see. Docker Compose gives everyone the same Postgres version with one command.

**Rules out:** a separate database per layer, and installing Postgres locally.

## 2026-12-03: uv manages the Python project

**Decided:** Use uv for the Python version, dependencies, virtual environment and lock file. Python 3.12.

**Why:** One fast tool instead of several, and `uv.lock` makes every machine and CI install exactly the same versions, so statistical results can be compared between runs. It was already installed.

**Rules out:** plain pip with requirements.txt, Poetry, conda.

## 2026-12-03: Expert mode planned for v2

**Decided:** After v1, add an expert mode so data engineers and analysts can inspect the evidence behind findings, trace root causes, tune checks and run their own analyses. The DBA tools return there too.

**Why:** Experts need to verify and dig into what PgPilot finds. Showing them the evidence also builds trust with non-experts' data teams.

**Constraint on v1:** every check stores its full evidence (statistics, thresholds, sample rows), not just pass or fail, so expert mode is a new view on existing data rather than a rewrite.

## 2026-12-03: Data trust assistant, not a DBA tool

**Decided:** PgPilot is a data engineering assistant that uses statistical methods to judge and improve data quality. Its core is ingestion, profiling, quality checks, monitoring (volume, freshness, drift) and Bayesian proof of fixes.

**Why:** The target users are organizations without data experts. Their main problem is not knowing whether their data is correct, complete and on time. Slow queries are a secondary problem for them.

**Rules out for v1:** query tuning, index advice, Postgres admin tools and expert migration features. These move to Later on the board.
