# Power BI report

Released file: `Central_America_Payment_Analytics_v1.0.pbix` (copy the actual verified report from the local project into this folder prior to publication). The analytical report was saved and validated by the project owner; the package builder did not receive the PBIX binary. 

The report imports data from SQL Server, so it can be opened with saved imported data in Power BI Desktop without rebuilding SQL first. For refresh, change the source in Power Query or Data Source Settings in a copy of the report to your own server/database and authenticate with your own credentials. Default development source: localhost / PowerBI_Portfolio. See [SQL rebuild steps](../sql/README.md). GitHub is a file repository, not a live Power BI report host.

Before uploading, verify the PBIX has no private source metadata, custom query credentials, or personal information; only the synthetic model should be included. KPI Validation is a hidden technical page, not a security mechanism.
