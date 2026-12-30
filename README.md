# Central America Payment Analytics

**Power BI PRO — Professional Portfolio | Yosets Loaiza | v1.0**

An end-to-end business analytics case study for retail payment attempts across five Central American markets, using Power BI, SQL Server and DAX. The project demonstrates business analysis, KPI design, data modelling, report development and functional/data-quality validation. All data and performance targets are synthetic and illustrative, not employer or industry data.

![Executive Overview — v1.0](screenshots/01-executive-overview.webp)

## Project at a glance

| Scope | Value |
|---|---|
| Dataset | 100,000 synthetic payment attempts |
| Markets | Costa Rica, El Salvador, Guatemala, Honduras, Nicaragua |
| Period | Jan 2025 – Dec 2026 (24 months) |
| Currency | USD |
| Report | 4 analytical pages + hidden technical validation page |
| Semantic model | 2 disconnected Import tables, 36 documented DAX measures |
| Tools | SQL Server 2025, SSMS, Power BI Desktop, DAX, Power Query |
| Data validation | SQL reconstruction and reconciliation passed on an independent database |

## Business objective

Provide regional financial-services and payment-operations stakeholders with a consolidated view of transaction volume, approved payment value, outcome rates and contactless adoption. Allow exploration by country, date, card brand and channel, compare performance with illustrative targets, and investigate individual attempts.

## Report walkthrough

| Page | Key features |
|---|---|
| [Executive Overview](screenshots/01-executive-overview.webp) | Headline KPIs, dynamic performance states, country comparison, monthly transaction trend |
| [Payment Performance](screenshots/02-payment-performance.webp) | Approved, declined and error outcomes; country outcome mix; monthly approval vs. 95% target |
| [Contactless Adoption](screenshots/03-contactless-adoption.webp) | Approved POS and contactless counts; adoption rate; gap to 70% target; country ranking and monthly trend |
| [Transaction Analysis](screenshots/04-transaction-analysis.webp) | Attempted amounts, six filters, transaction detail table and conditional status colors |

Navigation is available across the four analytical pages. The KPI Validation page remains hidden for technical checks. Screenshots are static previews; the PBIX is the interactive Desktop report.

## Regional baseline — results

| KPI | Value |
|---|---:|
| Total payment attempts | 100,000 |
| Approved / declined / technical errors | 94,088 / 4,529 / 1,383 |
| Approval / decline / technical error rate | 94.09% / 4.53% / 1.38% |
| Approved amount | USD 15,994,863.24 |
| Average approved ticket | USD 170.00 |
| Total attempted amount | USD 16,986,309.52 |
| Average attempted amount | USD 169.86 |
| Approved POS / contactless / non-contactless | 75,360 / 48,718 / 26,642 |
| Contactless adoption / gap to target | 64.65% / -5.35 pp |

### Illustrative business insights

- Costa Rica (97.46%) and El Salvador (95.91%) exceed the 95% approval target, while Honduras (90.06%) is below it.
- Regional contactless adoption is 64.65%, or 5.35 percentage points below target. Costa Rica leads at 77.68%; Honduras is at 49.43%.
- These synthetic patterns illustrate how an analyst might prioritize further investigation. The dataset does not provide decline reason codes or causal evidence.

## Model and implementation

The SQL fact table dbo.Transactions_100K is imported as Transactions (one row per attempt). The separate KPITargets table stores four active target definitions, directions and warning thresholds. DAX measures calculate outcome ratios and dynamic states (On Target, Warning, Critical, Not Available). A Month Start calculated date column supports monthly trends. Card brands, channels and entry-mode categories reflect synthetic POS and e-commerce cases.

## Open the report / reproduce the dataset

1. Open the [Power BI report folder](power-bi/) and download the v1.0 PBIX. Use Power BI Desktop to view its saved imported data.
2. To recreate the source, create a fresh SQL Server lab database. Extract the transaction ZIP, execute the transaction and KPI target scripts, then run the read-only audit.
3. To refresh from your database, use a copy of the PBIX, change data source settings to your server/database and authenticate independently.
4. See the full [SQL setup](sql/README.md) and [expected validation results](qa/sql-dax-export-review.md).

The SQL scripts are schema-and-data exports of the final synthetic dataset, not the original random generation algorithm. SQL Server rebuild and reconciliation were completed in a separate database on 2026-12-30 as confirmed by the owner and screenshots. GitHub hosts the files; it does not host a live Power BI Service deployment.

## Repository documentation

| Area | File |
|---|---|
| Business definition and stakeholder needs | [Project definition](docs/01-project-definition.md) |
| Functional and non-functional requirements, business rules | [Requirements and rules](docs/02-requirements-and-rules.md) |
| User stories and acceptance criteria | [User stories](docs/03-user-stories-and-acceptance-criteria.md) |
| Definitions, formulas and performance bands | [KPI dictionary](docs/04-kpi-dictionary.md) |
| Architecture, model and design limitations | [Technical implementation](docs/05-technical-implementation.md) |
| Actual measure documentation | [DAX formulas](dax/measures.md) |
| Database reconstruction | [SQL scripts](sql/README.md) |
| Functional & SQL reconciliation | [Validation report](qa/validation-report.md) |
| Evidence and test coverage | [Validation matrix](qa/validation-matrix.csv), [SQL/DAX export audit](qa/sql-dax-export-review.md) |

## Validation and scope

The exported data was independently parsed with decimal arithmetic: 100,000 unique IDs, zero invalid rows under the documented domain rules, and four active target definitions. The project owner confirmed Power BI refresh, functional scenarios, and the SQL Server rebuild. The 36 exported DAX measures reported Valid. Business-analysis documents summarize the approved project intent rather than asserting every original acceptance criterion was executed.

No formal interactive performance measurement or exhaustive boundary runtime verification is claimed. Detailed decline reasons, causal analysis, production transaction processing, banking integration and a dedicated drill-through page are outside implemented scope. This is an independent portfolio case study — not a real financial service, company dataset, or performance benchmark.
