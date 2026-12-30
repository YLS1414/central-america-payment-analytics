# KPI Dictionary — v1.0 implementation summary

| ID | KPI | Calculation | Format |
|---|---|---|---|
| KPI-01 | Total Transactions | Count all attempts in filter context | Integer |
| KPI-02 | Approved Amount | Sum amounts of approved attempts | USD |
| KPI-03 | Approval Rate | Approved attempts / all attempts | % |
| KPI-04 | Decline Rate | Declined attempts / all attempts | % |
| KPI-05 | Technical Error Rate | Error attempts / all attempts | % |
| KPI-06 | Average Ticket | Approved amount / approved attempts | USD |
| KPI-07 | Contactless Adoption Rate | Approved contactless POS attempts / approved POS attempts | % |

Additional measures:
- Approved, declined and technical error counts, each counting the matching outcome.
- Approved POS Transactions: count approved attempts in POS.
- Approved Contactless Transactions: count approved POS attempts using Contactless.
- Approved Non-Contactless Transactions: approved POS minus approved contactless.
- Contactless Target Gap: (actual rate minus target rate) × 100, in percentage points.
- Total Attempted Amount: sum Amount across all selected attempts, including failures.
- Average Attempted Amount: total attempted amount divided by total selected attempts.

Counts use zero where applicable. Undefined rates and averages use blank/N/A rather than an artificial rate; the contactless gap is blank if actual or target is unavailable.

## Performance bands

| KPI | On Target | Warning | Critical | Direction |
|---|---|---|---|---|
| Approval Rate | ≥95% | ≥92.5% and <95% | <92.5% | Higher |
| Decline Rate | ≤4% | >4% and ≤6% | >6% | Lower |
| Technical Error Rate | ≤1% | >1% and ≤2% | >2% | Lower |
| Contactless Adoption Rate | ≥70% | ≥60% and <70% | <60% | Higher |

Evaluate unrounded values. Green #16A34A = On Target; amber #D97706 = Warning; red #DC2626 = Critical; gray #94A3B8 = Not Available. Targets are stored as decimal fractions in KPITargets, with one active record per KPI. Missing actual, missing applicable target or inactive configuration must yield Not Available. Target integrity was confirmed (four unique active configurations). The comparison operators in the exported DAX implement the stated boundaries; exhaustive boundary and inactive-target runtime cases were not independently recorded.

Common slicers are Country, Transaction Date, Card Brand and Channel. Status and Entry Mode are confined to Transaction Analysis. A prior proposed headline adoption measure that ignores entry-mode filters was not approved; the report uses the context-sensitive rule and does not expose entry-mode filters on adoption KPI pages. With E-commerce selected, the adoption numerator and denominator are zero and the actual rate/gap are unavailable; the target can remain visible.

Targets apply uniformly across the five synthetic markets and period. They are project assumptions, not benchmarks or service commitments.
