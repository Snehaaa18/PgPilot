-- One database, four schemas. See docs/decisions.md (2026-12-10).
-- raw:     data exactly as it arrived (Olist files, simulator batches, imports)
-- staging: cleaned and typed by the dbt pipeline
-- marts:   tested, business-ready tables people report on
-- pgpilot: PgPilot's own records (runs, checks, findings, approvals)
CREATE SCHEMA IF NOT EXISTS raw;
CREATE SCHEMA IF NOT EXISTS staging;
CREATE SCHEMA IF NOT EXISTS marts;
CREATE SCHEMA IF NOT EXISTS pgpilot;
