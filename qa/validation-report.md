# Functional & technical validation — report v1.0

The following evidence was recorded during development. Values visible in project screenshots are identified in the matrix; other test outcomes were confirmed by the project owner. The original PBIX and SQL Server were not independently opened by the documentation author. This report does not assert unexecuted tests passed.

## Regional reconciliation

100,000 total attempts = 94,088 approved + 4,529 declined + 1,383 technical errors. Rates at displayed precision: 94.09%, 4.53%, 1.38%. The contactless denominator is 75,360 approved POS attempts; numerator 48,718; 26,642 non-contactless. Adoption 64.65%, target 70%, gap -5.35 pp. Total attempted amount USD 16,986,309.52, average USD 169.86; these two are independently visible in the user's SQL and Power BI screenshots.

## Contactless by country (SQL result shown by owner)

| Country | Approved POS | Approved contactless | Approved non-contactless | Adoption | Gap (pp) |
|---|---:|---:|---:|---:|---:|
| Costa Rica | 15,559 | 12,086 | 3,473 | 77.68% | +7.68 |
| El Salvador | 15,415 | 11,276 | 4,139 | 73.15% | +3.15 |
| Guatemala | 15,040 | 9,764 | 5,276 | 64.92% | -5.08 |
| Nicaragua | 14,973 | 8,487 | 6,486 | 56.68% | -13.32 |
| Honduras | 14,373 | 7,105 | 7,268 | 49.43% | -20.57 |
| Regional | 75,360 | 48,718 | 26,642 | 64.65% | -5.35 |

The five country rows reconcile to regional counts. The regional rate is a ratio of summed counts, not an unweighted average of country percentages.

## Evidence and remaining checks

See [validation matrix](validation-matrix.csv). Combined Guatemala/Visa/POS/2025 scenario: 4,082 attempts, approved amount USD 651,256.44, average ticket USD 169.77, approval 93.97%, decline 4.75%, error 1.27%, contactless adoption 64.89%. The contactless numerator is 2,489 of 3,836 approved POS attempts. The six-filter detail page shows 2,489 transactions (including Approved and Contactless). Its exact filtered total amount was verified from the SQL export and then confirmed by the rebuild audit: USD 428,503.36; average USD 172.16.

The four clean report screenshots are included in [screenshots](../screenshots/README.md). Raw SSMS screenshots showing a local machine/account are excluded from the public package. The historical 10-row prototype is retained separately in the owner’s local backup, not part of this release.

Completed (owner confirmation and screenshots): functional checks, regional/country/monthly SQL reconciliation, report navigation, disconnected model, Import mode, type checks, data refresh and successful SQL rebuild validation on 2026-12-30. Independent file parsing reproduced all outcomes; see [SQL and DAX export review](sql-dax-export-review.md). Not independently measured: exhaustive threshold/empty-filter runtime test coverage and interactive response time. External publication and final PBIX privacy review remain owner checks.
