# Decisions

Newest first. Each entry says what was decided, why, and what it rules out.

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
