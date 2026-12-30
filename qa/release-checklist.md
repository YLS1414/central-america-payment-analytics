# Release v1.0 — verification and limitations

## Completed
- [x] Four analytical pages and navigation, KPI Validation hidden (owner confirmation).
- [x] Two disconnected Import-mode tables, relevant types and Month Start (owner confirmation and screenshots).
- [x] Source local SQL Server, refresh succeeded (owner confirmation).
- [x] Four clean report captures (no application chrome or account names).
- [x] Two schema-and-data exports reviewed and 100,000 unique transaction IDs parsed; 36 DAX measures documented.
- [x] Both SQL seed scripts executed on a separate database; corrected audit returned zero invalid rows and four unique active KPI settings (owner screenshot, 2026-12-30).
- [x] Regional/country and six-filter totals reconcile (owner screenshot and independent parsing).
- [x] Report v1.0 saved; report size reported around 1.51 MiB.

## Remaining at publication
- [ ] Include the local, verified v1.0 PBIX in power-bi and inspect data source/Power Query metadata once more for private data and secrets.
- [ ] Confirm no raw 52 MiB SQL backup, raw SSMS evidence, duplicate screenshots, temporary files, or prototype history is in the public upload.
- [ ] Verify README and screenshot links render in the review repository; confirm the PBIX downloads/opens with saved imported data.
- [ ] Choose a repository license only with the owner's approval; no license file is included by default.
- [ ] Owner authorizes public visibility, publishes, and checks access while logged out.

## Limitations, not claimed as passed
Interactive response time was not formally measured; there is no validated SLA. Exhaustive KPI boundary, missing/inactive target, and no-match runtime tests were not independently recorded. Detailed decline reason codes and a dedicated drill-through page are outside implemented scope. Hidden validation pages are not a security boundary. No public Power BI Service deployment has been established.
