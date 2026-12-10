# PgPilot

## North star

**PgPilot is a data engineering assistant that uses statistics to tell a team whether their data can be trusted, and proves it.**

It is for organizations without data experts. It gets their data in, explains it in plain language, keeps it clean and monitored, and backs every finding and every fix with statistical evidence instead of guesswork.

Central idea in four words: **ingest, understand, monitor, prove.**

## The scope test

Before starting any feature, ask:

> Does this help a non-expert decide whether their data can be trusted, or fix it when it can't?

If the answer is no, it goes to "Later" on the board, however interesting it is.

**In scope:** ingestion and type inference, profiling, data quality checks, deduplication and record linkage, data contracts and tests, dbt pipelines, volume, freshness and drift monitoring, changepoints, Bayesian impact of pipeline changes, lineage, plain-language reports, PII protection, audit and approval.

**Out of scope for v1:** query tuning, index advice, vacuum, lock and backup administration, zero-downtime migrations, schema drift across environments, orchestrators. These are DBA features, not data trust features.

## Expert mode (v2)

After v1 works for non-experts, PgPilot gets an expert mode for data engineers and analysts who want to analyze and diagnose for themselves. It is a second view on the same engine, not a separate product:

- **Show the evidence:** test statistics, p-values, priors, posteriors, thresholds and the sample rows behind every finding.
- **Root cause:** trace an anomaly upstream through lineage to the run, source or column where it started.
- **Tune and extend:** adjust thresholds, priors and seasonality; write custom checks and contracts.
- **Compare:** diff any two runs or time windows, column by column.
- **Go deeper:** run their own SQL and statistical tests in a sandbox, and export results to a notebook.
- **Database diagnostics:** the DBA tools moved to Later (query plans, index advice, vacuum, locks, backups) return here.

To make v2 a view rather than a rewrite, v1 follows one rule: **every check stores its full evidence**, not just pass or fail. The plain-language summary is generated from that evidence.

## Principles

1. **Every claim comes with uncertainty.** Report intervals and probabilities, not bare numbers. "Revenue dropped 3.1% (95% interval 2.6 to 3.7%)", not "revenue dropped".
2. **Prefer robust statistics.** Use median and MAD over mean and standard deviation, and account for seasonality before flagging anomalies.
3. **Correct for many tests.** When hundreds of columns are checked, control the false discovery rate.
4. **Measure the detectors.** The data feed simulator injects known faults, so every detector gets a precision and recall score.
5. **Nothing changes without approval.** Every write is planned, rehearsed on a copy, logged, and approved by a person.
6. **Personal data never reaches the AI.** Mask PII before anything leaves the database.
7. **Plain language first.** Every output must be readable by someone who has never written SQL, with the SQL shown for those who want it.

## Stack and features

The north star, the scope test and the principles above are fixed. The stack and the feature list are not: we choose them as we build, ticket by ticket, and stay open to better ideas.

When a ticket needs a tool or library, compare a couple of options briefly, pick one, and record it in `docs/decisions.md` with the reason. Then add it to the list below. A new feature idea is welcome at any time if it passes the scope test.

**Decided so far:** Python 3.12 managed with uv, and Postgres 16 in Docker Compose (one database, schemas raw, staging, marts and pgpilot).

**Starting points, not yet decided:** FastMCP, dbt, scipy, statsmodels, PyMC. Demo data (decided): the Kiva microloans dataset, replayed day by day by a data feed simulator, with Indian government CSR spending data as a second real-world test.

## How we work

- The ticket board is the source of truth for what's next: https://claude.ai/code/artifact/63e091f6-8e7b-4b66-961b-616bc9015795
- One ticket at a time, in order. Every ticket has an owner: the user or Claude.
- Review swaps owners. When the owner finishes, the ticket moves to In review and the other person reviews it. When the user finishes a ticket, Claude reviews it. When Claude finishes one, the user reviews it. Only the reviewer moves a ticket to Done.
- Claude is not notified of board changes. At the start of each session, and whenever the user says "review", check the board for tickets in In review that the user owns, and review them against their "Done when" list and this file.
- Read the ticket's notes on the board before starting it.
- One branch per ticket, named `pg-<n>-short-name`. Commit messages start with the ticket key, like `PG-1: add docker compose`.
- This is also a learning project: explain the why behind each piece, and leave the user room to write parts themselves when they ask.
- Record any decision that changes direction, scope or stack in `docs/decisions.md`.
