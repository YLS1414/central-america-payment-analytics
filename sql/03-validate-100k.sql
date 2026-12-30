-- Select the dedicated project database or a separate reconstructed test database before running.
-- Read-only data checks. No data creation, deletion or updates.
-- V1.0 reference: seed scripts exported from the original synthetic dataset; target gap uses the released 70% benchmark.
SET NOCOUNT ON;

-- Data quality. Expected 100000 rows and unique IDs; zero invalid rows.
SELECT COUNT_BIG(*) AS [RowCount],
       COUNT_BIG(DISTINCT TransactionID) AS UniqueIDs,
       MIN(TransactionDate) AS FirstDate,
       MAX(TransactionDate) AS LastDate,
       SUM(CASE WHEN TransactionID IS NULL OR TransactionDate IS NULL
                  OR TransactionDate < '20250101' OR TransactionDate >= '20270101'
                  OR Country IS NULL OR Country NOT IN ('Costa Rica','Guatemala','Honduras','Nicaragua','El Salvador')
                  OR CardBrand IS NULL OR CardBrand NOT IN ('Visa','Mastercard','AmEx')
                  OR Channel IS NULL OR Channel NOT IN ('POS','E-commerce')
                  OR EntryMode IS NULL
                  OR (Channel='POS' AND EntryMode NOT IN ('Contactless','Chip','Magnetic Stripe'))
                  OR (Channel='E-commerce' AND EntryMode<>'CNP')
                  OR Status IS NULL OR Status NOT IN ('Approved','Declined','Technical Error')
                  OR Amount IS NULL OR Amount<=0 THEN 1 ELSE 0 END) AS InvalidRows
FROM dbo.Transactions_100K;

-- Target audit: four rows; verify active definitions against the KPI dictionary.
SELECT KPIID,KPIName,TargetValue,WarningThreshold,Direction,IsActive
FROM dbo.KPITargets ORDER BY KPIID;
SELECT COUNT(*) AS TargetRows, COUNT(DISTINCT KPIID) AS UniqueKPIIDs,
       SUM(CASE WHEN IsActive=1 THEN 1 ELSE 0 END) AS ActiveRows
FROM dbo.KPITargets;

-- Independent KPI counts, sum and ratio by region/country/month.
WITH Metrics AS (
 SELECT
   CASE WHEN GROUPING(Country)=0 THEN 'Country'
        WHEN GROUPING(MonthStart)=0 THEN 'Month' ELSE 'Regional' END AS Scope,
   Country, MonthStart,
   COUNT(*) AS TotalTransactions,
   COUNT(CASE WHEN Status='Approved' THEN 1 END) AS Approved,
   COUNT(CASE WHEN Status='Declined' THEN 1 END) AS Declined,
   COUNT(CASE WHEN Status='Technical Error' THEN 1 END) AS TechnicalErrors,
   SUM(CASE WHEN Status='Approved' THEN Amount ELSE 0 END) AS ApprovedAmount,
   SUM(Amount) AS TotalAttemptedAmount,
   COUNT(CASE WHEN Status='Approved' AND Channel='POS' THEN 1 END) AS ApprovedPOS,
   COUNT(CASE WHEN Status='Approved' AND Channel='POS' AND EntryMode='Contactless' THEN 1 END) AS ApprovedContactless
 FROM (
   SELECT *,DATEFROMPARTS(YEAR(TransactionDate),MONTH(TransactionDate),1) AS MonthStart
   FROM dbo.Transactions_100K
   WHERE TransactionDate >= '20250101' AND TransactionDate < '20270101'
 ) AS t
 GROUP BY GROUPING SETS ((),(Country),(MonthStart))
)
SELECT Scope,Country,MonthStart,TotalTransactions,Approved,Declined,TechnicalErrors,
 CAST(ApprovedAmount AS decimal(18,2)) AS ApprovedAmount,
 CAST(ApprovedAmount/NULLIF(Approved,0) AS decimal(18,2)) AS AverageTicket,
 CAST(100.0*Approved/NULLIF(TotalTransactions,0) AS decimal(6,2)) AS ApprovalRatePct,
 CAST(100.0*Declined/NULLIF(TotalTransactions,0) AS decimal(6,2)) AS DeclineRatePct,
 CAST(100.0*TechnicalErrors/NULLIF(TotalTransactions,0) AS decimal(6,2)) AS TechnicalErrorRatePct,
 ApprovedPOS,ApprovedContactless,ApprovedPOS-ApprovedContactless AS ApprovedNonContactless,
 CAST(100.0*ApprovedContactless/NULLIF(ApprovedPOS,0) AS decimal(6,2)) AS ContactlessAdoptionPct,
 CAST(100.0*ApprovedContactless/NULLIF(ApprovedPOS,0)-70.0 AS decimal(6,2)) AS ContactlessGapPP,
 CAST(TotalAttemptedAmount AS decimal(18,2)) AS TotalAttemptedAmount,
 CAST(TotalAttemptedAmount/NULLIF(TotalTransactions,0) AS decimal(18,2)) AS AverageAttemptedAmount
FROM Metrics
ORDER BY CASE Scope WHEN 'Regional' THEN 0 WHEN 'Country' THEN 1 ELSE 2 END, Country,MonthStart;

-- Detail reconciliation: first 11 IDs.
SELECT TOP (11) TransactionID,TransactionDate,Country,CardBrand,Channel,EntryMode,Status,Amount
FROM dbo.Transactions_100K ORDER BY TransactionID;

-- Six-filter scenario: expected 2489.
SELECT COUNT(*) AS TotalTransactions,CAST(SUM(Amount) AS decimal(18,2)) AS TotalAttemptedAmount,
       CAST(SUM(Amount)/NULLIF(COUNT(*),0) AS decimal(18,2)) AS AverageAttemptedAmount
FROM dbo.Transactions_100K
WHERE Country='Guatemala' AND CardBrand='Visa' AND Channel='POS'
  AND Status='Approved' AND EntryMode='Contactless'
  AND TransactionDate >= '20250101' AND TransactionDate < '20260101';
