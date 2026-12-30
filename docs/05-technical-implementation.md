# Technical implementation

## Data model

The SQL Server fact table `dbo.Transactions_100K` is imported as Transactions. Verified SQL columns: TransactionID (unique), TransactionDate (date), Country, CardBrand, Channel, EntryMode, Status, Amount (decimal USD).

KPITargets is imported as a configuration table: KPIID, KPIName, TargetValue, WarningThreshold, Direction and IsActive. The owner verified the disconnected design and Import mode for both tables. KPI-specific measures select the target using text KPIID (VARCHAR(10) in SQL); transaction ID is INT identity, TransactionDate DATE, Amount DECIMAL(10,2), TargetValue and WarningThreshold DECIMAL(9,6), IsActive BIT.

Month Start is a calculated date column representing the first day of each transaction month; trend visuals use it directly rather than its auto-generated hierarchy. Data covers 24 months.

## Report design

1920×1080 canvas; dark navy #12253E, background #EEF2F7, white cards, blue trends and color-coded states. Native page navigator on all four analytical pages; KPI Validation remains hidden. The page navigator reflects the selected page.

## Validation

Independent SQL counts, sums and ratios were compared against the report during development. See QA notes. The supplied DAX export contains 36 measures, all reported Valid; formulas are documented in [DAX measures](../dax/measures.md). The owner confirmed refresh and both seed scripts plus audit in an independent database. All 100,000 rows and four active targets reconcile. Timed interaction response has not been measured.

## Limitations

- Synthetic data cannot support real-world claims about payment performance, revenue, settlement or financial risk.
- No detailed decline/error reason codes are available. Transaction Analysis exposes final status, not root cause.
- Transaction Analysis includes a filtered transaction-detail table, not an established dedicated drill-through action.
- Source connection, credentials and refresh depend on the reader's local environment. No production gateway or published interactive Power BI Service report is established.
- The exported placeholder measure Medida = BLANK() was retained. No automatic model cleanup was performed. See the DAX scope caveat for fixed CALCULATE status filters.
