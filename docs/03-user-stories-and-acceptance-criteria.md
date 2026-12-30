# User Stories & Acceptance Criteria

**Status:** Phase 1.3 approved (6 epics, 16 stories, 56 criteria). This English summary reconstructs the approved intent; not a verbatim baseline. Criteria are expected behaviors, not proof of execution.

## Epics
EP-01 Executive Analytics · EP-02 Payment Technology · EP-03 Transaction Analysis · EP-04 Payment Performance · EP-05 Dashboard Interactivity · EP-06 Data Integration & Quality

## HU-001 — Contactless adoption

EP-02 · RF-008

As a Financial Services Manager, I want to measure contactless adoption, so that I can identify payment technology uptake.

- **CA-001** — Approved contactless POS / approved POS, shown as a percentage with two decimals.
- **CA-002** — No approved POS attempts: N/A.
- **CA-003** — Approved POS exists but no approved contactless: 0%.
- **CA-004** — All approved POS attempts are contactless: 100%.
- **CA-005** — Applicable country/date selections recalculate the rate.

## HU-002 — Total transactions

EP-01 · RF-001

As a Financial Services Manager, I want to view total attempts, so that I can understand payment volume.

- **CA-006** — Include all three outcomes.
- **CA-007** — Country selection recalculates the count.
- **CA-008** — No matching attempts: 0.

## HU-003 — Approved amount

EP-01 · RF-002

As a Financial Services Manager, I want to view approved USD value, so that I can assess successful payment volume.

- **CA-009** — Sum approved amounts in USD, with two decimals.
- **CA-010** — Exclude declines and errors.
- **CA-011** — No approved attempts: USD 0.

## HU-004 — Transaction status rates

EP-04 · RF-003

As a Financial Services Manager, I want to view outcome counts and rates by country, so that I can compare performance and investigate issues.

- **CA-012** — Approval rate: approved / total, two decimals.
- **CA-013** — Decline rate: declined / total, two decimals.
- **CA-014** — Technical error rate: errors / total, two decimals.
- **CA-015** — No matching attempts: counts zero; rates N/A; empty distribution.
- **CA-016** — Changing or clearing filters recomputes related visuals within the response target.
- **CA-017** — Outcome counts reconcile to total; unrounded rates sum to 100% when attempts exist.
- **CA-018** — An absent status with nonzero attempts yields 0%.

## HU-005 — Average ticket

EP-01 · RF-004

As a Financial Services Manager, I want to view average approved ticket, so that I can understand successful transaction size.

- **CA-019** — Approved amount / approved attempt count.
- **CA-020** — Exclude rejected and errored attempts.
- **CA-021** — No approved attempts: N/A.

## HU-006 — Country comparison

EP-03 · RF-005

As a Country Manager, I want to compare country metrics, so that I can identify local performance variation.

- **CA-022** — Show country breakdown.
- **CA-023** — Country filters recalculate metrics.
- **CA-024** — Country with no attempts: counts zero; rates N/A.

## HU-007 — Transaction trends

EP-03 · RF-006

As a Financial Services Manager, I want to view chronological trends, so that I can identify changes over time.

- **CA-025** — Display data in chronological order.
- **CA-026** — Apply date filters.
- **CA-027** — Allow year/month/day drill where supported.

## HU-008 — Card brand analysis

EP-03 · RF-007

As a Payment Operations Analyst, I want to compare brands, so that I can understand brand participation.

- **CA-028** — Support all three configured brands.
- **CA-029** — Display brand participation.
- **CA-030** — Brand filters recalculate related metrics.

## HU-009 — Entry-mode analysis

EP-02 · RF-008

As a Payment Operations Analyst, I want to compare payment entry modes, so that I can understand technology performance.

- **CA-031** — Show counts and approval rates by entry mode.
- **CA-032** — POS supports the three POS entry modes.
- **CA-033** — E-commerce uses CNP.

## HU-010 — Channel analysis

EP-02 · RF-009

As a Financial Services Manager, I want to compare POS and E-commerce, so that I can evaluate channel performance.

- **CA-034** — Display indicators by channel.
- **CA-035** — Display channel participation.
- **CA-036** — Channel selection recalculates applicable metrics.

## HU-011 — Interactive filters

EP-05 · RF-010

As a Dashboard User, I want to apply filters, so that I can explore specific segments.

- **CA-037** — Related visuals update.
- **CA-038** — Combined filters intersect as applicable.
- **CA-039** — Clearing filters restores default context.
- **CA-040** — No-match scenarios follow zero and N/A rules.

## HU-012 — SQL data refresh

EP-06 · RF-011

As a Business Analyst, I want to refresh the report, so that I can use reliable and current source data.

- **CA-041** — New data appears after successful refresh.
- **CA-042** — A full refresh reflects edited/deleted source rows.
- **CA-043** — Refresh failure is surfaced, not reported as success.
- **CA-044** — Results reconcile between SQL and Power BI.

## HU-013 — Reason analysis

EP-04 · RF-012

As a Payment Operations Analyst, I want to analyze reasons for failed transactions, so that I can prioritize operational investigation.

- **CA-045** — Show decline reason counts.
- **CA-046** — Distinguish technical-error reasons.
- **CA-047** — Rank reasons by frequency.

## HU-014 — KPI targets

EP-01 · RF-013

As a Financial Services Manager, I want to compare actual performance with targets, so that I can prioritize corrective actions.

- **CA-048** — Show actual and target values.
- **CA-049** — Show deviation.
- **CA-050** — Classify according to performance direction.
- **CA-051** — Missing actual or target is N/A.

## HU-015 — Drill-through

EP-05 · RF-014

As a Dashboard User, I want to open transaction details, so that I can investigate a selected segment.

- **CA-052** — Open details for selected category.
- **CA-053** — Preserve applicable filters.
- **CA-054** — Provide clear return navigation.

## HU-016 — Tooltips

EP-05 · RF-015

As a Dashboard User, I want to view contextual tooltips, so that I can understand values without leaving the visual.

- **CA-055** — Hover displays relevant explanation.
- **CA-056** — Values reflect the visual context.

