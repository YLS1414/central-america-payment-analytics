# SQL Server reproduction — v1.0

These scripts reconstruct the released **synthetic dataset** and its KPI configuration. They are SSMS schema-and-data exports, not the original random-data generator. The original export was inspected and all 100,000 transaction INSERT statements were parsed; KPI totals were independently recalculated. See [the export review](../qa/sql-dax-export-review.md).

## Files and prerequisites

- `01-create-and-seed-transactions.zip`: unzip to obtain `01-create-and-seed-transactions.sql` (schema, primary key, positive-amount check, identity handling and all data).
- `02-create-kpi-targets.sql`: schema and all four target rows.
- [`03-validate-100k.sql`](03-validate-100k.sql): independent read-only reconciliation.
- SQL Server 2025 and SSMS were the source environment. Earlier versions have not been tested. The two seed scripts are Unicode exports.

## Reproduce in a fresh database

1. Create an empty database with a unique name (for example, `PowerBI_Portfolio_Validation_v1`). Never run seed scripts against the existing project database or any database containing valuable data.
2. Select the new database explicitly in SSMS and verify `SELECT DB_NAME();` in each execution window. Both seed scripts intentionally omit USE DATABASE.
3. Open and run the extracted transaction script in that new database. Wait for completion; check the Messages tab for errors.
4. Select the same fresh database and run the KPI target script.
5. In the same database, run the read-only validation SQL and compare with the [expected results](../qa/sql-dax-export-review.md). Do not rerun seed scripts on already populated tables.

The supplied PBIX uses imported data and the local source `localhost / PowerBI_Portfolio`. Viewing the imported report does not require rebuilding SQL. To refresh from a different database, change the source in a separate copy of the PBIX and configure local connection credentials.

**Verification status (2026-12-30):** both seed scripts ran in the new PowerBI_Portfolio_Validation_v1 database and the original 100,000 rows / four KPI records were reconciled successfully, as confirmed by the project owner and SQL screenshots. Audit alias [RowCount] is escaped to avoid a T-SQL reserved-word syntax error. No credentials or original source database are needed to inspect the files.
