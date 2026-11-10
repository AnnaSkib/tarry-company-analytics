-- 1. Sales representative performance comparison
-- Compares target achievement, sales volume, transaction value
-- and average discount across sales representatives.

WITH TargetSummary AS
(SELECT
	SalesRepID
	, AVG(Realization) AS AvgRealization
	, SUM(CASE WHEN Realization >= 100 THEN 1 ELSE 0 END) AS MonthsOnTarget
	, SUM(CASE WHEN Realization < 100 THEN 1 ELSE 0 END) AS MonthsBelowTarget
FROM vw_Target_Performance
WHERE TargetYear IN (2022, 2023, 2024)
GROUP BY SalesRepID)

, SalesSummary AS
(SELECT
	SalesRepID
	, SUM(NetSales) AS TotalNetSales
	, COUNT(*) AS TotalTransactions
FROM vw_Sales_Detailed
WHERE YEAR(SaleDate) IN (2022, 2023, 2024)
GROUP BY SalesRepID)

, DiscountSummary AS
(SELECT
	SalesRepID
	, AVG(Discount) AS AvgDiscount
FROM FactSales
WHERE YEAR(SaleDate) IN (2022, 2023, 2024)
GROUP BY SalesRepID)

, FinalResults AS
(SELECT
	sr.SalesRepID
	, sr.SalesRepName
	, dt.TeamName AS Team
	, ts.AvgRealization
	, ts.MonthsOnTarget
	, ts.MonthsBelowTarget
	, ss.TotalNetSales
	, ss.TotalTransactions
	, ds.AvgDiscount
	, ss.TotalNetSales / NULLIF(ss.TotalTransactions, 0) AS AvgTransactionValue
FROM DimSalesRep sr
INNER JOIN DimTeams dt
ON sr.TeamID = dt.TeamID
INNER JOIN TargetSummary ts
ON sr.SalesRepID = ts.SalesRepID
INNER JOIN SalesSummary ss
ON sr.SalesRepID = ss.SalesRepID
LEFT JOIN DiscountSummary ds
ON sr.SalesRepID = ds.SalesRepID)

SELECT
	SalesRepID
	, SalesRepName
    , Team
    , AvgRealization
    , MonthsOnTarget
    , MonthsBelowTarget
    , TotalNetSales
    , TotalTransactions
    , AvgDiscount
    , AvgTransactionValue
    , RANK() OVER (PARTITION BY Team ORDER BY MonthsOnTarget DESC, AvgRealization DESC) AS TeamRank
    , RANK() OVER (ORDER BY MonthsOnTarget DESC, AvgRealization DESC) AS OverallRank
FROM FinalResults
ORDER BY Team, TeamRank;