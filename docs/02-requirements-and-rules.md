# Functional Requirements & Business Rules

**Status:** Phase 1.2 approved; RN-021–030 approved during Phase 1.4. The wording below is a portfolio-ready reconstruction, not the verbatim original.

## Functional requirements

| ID | Requirement | Priority |
|---|---|---|
| RF-001 | Display total payment attempts | Must |
| RF-002 | Display approved payment amount in USD | Must |
| RF-003 | Display approval, decline and technical-error rates | Must |
| RF-004 | Display average approved ticket | Must |
| RF-005 | Compare performance by country | Must |
| RF-006 | Analyze trends over time | Must |
| RF-007 | Analyze payment card brands | Must |
| RF-008 | Analyze entry modes and contactless adoption | Must |
| RF-009 | Compare POS and E-commerce channels | Must |
| RF-010 | Enable interactive filters | Must |
| RF-011 | Refresh data from SQL Server | Must |
| RF-012 | Analyze decline and error reasons | Should |
| RF-013 | Compare applicable KPIs against goals | Must |
| RF-014 | Provide drill-through details | Should |
| RF-015 | Provide informative tooltips | Could |

## Business rules

| ID | Rule |
|---|---|
| RN-001 | Each payment attempt has a unique identifier. |
| RN-002 | The five defined countries are in scope. |
| RN-003 | Each attempt has one final status. |
| RN-004 | All amounts use USD. |
| RN-005 | In-scope period is 2025–2026. |
| RN-006 | Attempt amount is positive. |
| RN-007 | The supported brands are Visa, Mastercard and AmEx. |
| RN-008 | The supported channels are POS and E-commerce. |
| RN-009 | POS supports Contactless, Chip and Magnetic Stripe. |
| RN-010 | E-commerce uses CNP. |
| RN-011 | Data is synthetic; no personal or payment credentials. |
| RN-012 | Total transactions include all three final statuses. |
| RN-013 | Approved amount excludes declines and technical errors. |
| RN-014 | Approval rate is approved attempts divided by all attempts. |
| RN-015 | Decline rate is declined attempts divided by all attempts. |
| RN-016 | Technical-error rate is technical errors divided by all attempts. |
| RN-017 | Average ticket is approved amount divided by approved attempt count. |
| RN-018 | Contactless adoption is approved contactless POS attempts divided by approved POS attempts. |
| RN-019 | KPIs respond to applicable filters. |
| RN-020 | A zero denominator produces unavailable (blank / N/A), not an invented rate. |
| RN-021 | Performance KPIs have an explicit target and direction. |
| RN-022 | Use defined warning and critical thresholds. |
| RN-023 | Deviation is actual minus target, expressed in percentage points. |
| RN-024 | Interpret performance according to direction. |
| RN-025 | Missing actual value or target produces N/A. |
| RN-026 | Performance ranges are mutually exclusive and exhaustive for valid values. |
| RN-027 | Classify using the unrounded value. |
| RN-028 | Apply consistent classification across pages. |
| RN-029 | Show status text as well as color. |
| RN-030 | Descriptive KPIs without targets receive no performance classification. |

### Proposed validation rules — not yet signed off

RN-031: respect country, date and brand. RN-032: proposed dedicated adoption KPI ignores entry-mode filters. RN-033: if channel excludes POS, adoption is N/A. RN-034: prevent status filters from distorting outcome rates. RN-035: unique, valid target configuration. RN-036: explain classification near rounding boundaries.

**Open decision:** RN-032 differs from the prototype's entry-mode-sensitive behavior. Do not mark RN-031–036 approved or change the prototype without reviewing the desired business semantics.

## Non-functional requirements

| ID | Requirement |
|---|---|
| RNF-001 | Target interactive response under 3 seconds in the defined test environment; measurement pending. |
| RNF-002 | Consistent, intuitive navigation. |
| RNF-003 | No confidential or personal data. |
| RNF-004 | English report labels. |
| RNF-005 | No duplicate transaction IDs. |
| RNF-006 | SQL and Power BI results reconcile. |
| RNF-007 | Functional and technical documentation. |
| RNF-008 | Reproducible setup and validation. |

## Implementation scope note (v1.0)
The completed analytical pages use Country, Transaction Date, Card Brand and Channel filters. Transaction Status and Entry Mode are restricted to Transaction Analysis, which uses all-attempt metrics. This avoids misleading outcome rates on the executive pages without claiming that the proposed headline-ignore-EntryMode design was approved. The dataset contains status categories, but not detailed decline reason codes; RF-012 therefore has limited coverage. A transaction-detail table is available; dedicated drill-through functionality (RF-014) is not established. The owner confirmed refresh and successful SQL reconstruction/reconciliation. Boundary and inactive-target behavior are documented by the DAX logic; exhaustive runtime tests were not independently recorded. Timed interaction performance was not measured.
