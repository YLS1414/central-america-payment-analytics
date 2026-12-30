# SQL and DAX export review — release v1.0

## Evidence and scope

- Source: user-supplied SQL export archive, KPI configuration script, read-only audit SQL, DAX_Measures_Export.xlsx and prior dashboard screenshots.
- Archive CRC verification: PASS. One SQL member, 55,167,170 uncompressed bytes (UTF-16).
- Independent parsing: exactly 100,000 INSERT rows, 100,000 unique TransactionIDs; all dates 2025-01-01 through 2026-12-31 (24 months); five countries and expected card brands, channels, entry modes and statuses; zero invalid date, amount or channel/entry-mode rows using the validation rules. Transactions amounts recalculated using decimal arithmetic.
- Reviewed SQL statements and schema: no credential declarations, logins, permission grants, DROP, DELETE or TRUNCATE observed. This is a review of supplied scripts, not a complete PBIX security audit.
- DAX: all 36 exported measures reported State = Valid. Multiline formulas consolidated from Excel, not executed by this review. See [measures](../dax/measures.md).
- KPIID in the actual SQL schema is VARCHAR(10), matching text values in DAX. Source TransactionDate is DATE, Amount DECIMAL(10,2), target values DECIMAL(9,6), IsActive BIT. TransactionID is an INT identity primary key; KPIID is a primary key.
- The unused-looking measure Medida returns BLANK(); dependency status was not verified, so no model edits are proposed in this release.

## Regional reconciliation (calculated from seed rows)

| Metric | Result |
|---|---:|
| Total transactions | 100,000 |
| Approved / declined / technical errors | 94,088 / 4,529 / 1,383 |
| Approval / decline / technical error rates | 94.09% / 4.53% / 1.38% |
| Total attempted amount | $16,986,309.52 |
| Average attempted amount | $169.86 |
| Approved amount | $15,994,863.24 |
| Average approved ticket | $170.00 |
| Approved POS / contactless / non-contactless | 75,360 / 48,718 / 26,642 |
| Contactless adoption rate | 64.65% |
| Contactless gap | -5.35 pp |

## Country reconciliation

| Country | Total | Approved | Declined | Errors | Approval | Contactless adoption |
|---|---:|---:|---:|---:|---:|---:|
| Costa Rica | 19,942 | 19,435 | 389 | 118 | 97.46% | 77.68% |
| El Salvador | 20,083 | 19,262 | 710 | 111 | 95.91% | 73.15% |
| Guatemala | 19,977 | 18,777 | 958 | 242 | 93.99% | 64.92% |
| Honduras | 19,964 | 17,980 | 1,385 | 599 | 90.06% | 49.43% |
| Nicaragua | 20,034 | 18,634 | 1,087 | 313 | 93.01% | 56.68% |

Six-filter scenario (Guatemala, Visa, POS, Approved, Contactless, calendar 2025): 2,489 transactions, $428,503.36 attempted amount, $172.16 average. 

## Actual KPI configuration

| ID | KPI | Target | Warning limit | Direction | Active |
|---|---|---:|---:|---|---|
| KPI-03 | Approval Rate | 95% | 92.5% | Higher | Yes |
| KPI-04 | Decline Rate | 4% | 6% | Lower | Yes |
| KPI-05 | Technical Error Rate | 1% | 2% | Lower | Yes |
| KPI-07 | Contactless Adoption Rate | 70% | 60% | Higher | Yes |

The regional values are all Warning under the released DAX thresholds. Equality at target is On Target and equality at warning limit is Warning when target is not met. Blank actual value or inactive KPI is Not Available in the shared status measure.

## SQL Server rebuild — 2026-12-30

- PASS — project owner executed both seed scripts in PowerBI_Portfolio_Validation_v1, then ran the independent validation after correcting the reserved alias RowCount to [RowCount]. Screenshot showed 100,000 rows, 100,000 unique IDs, 0 invalid rows, dates 2025-01-01 to 2026-12-31, four unique active targets, regional/country results and the six-filter case (2,489 / $428,503.36 / $172.16). Owner confirmed all results matched.
- Actual DAX runtime checks and report interactions: previously confirmed by user, not rerun during this export review.
- Final external publishing check: owner must attach the actual v1.0 PBIX, ensure there are no secrets or private metadata, and verify public repository access. The documentation author did not open the binary or run SQL Server directly.
