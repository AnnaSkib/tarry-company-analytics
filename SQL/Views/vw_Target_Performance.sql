/*
View: vw_Target_Performance

Purpose:
Provides a monthly sales performance analysis against individual sales targets.

Grain:
1 row = 1 sales representative + 1 year + 1 month

Includes:
- Sales representative ID
- Sales year and month
- Total net sales
- Total number of transactions
- Monthly sales target
- Difference between actual sales and target
- Target realization percentage
*/

CREATE VIEW [dbo].[vw_Target_Performance] AS 

WITH MonthlySales AS
(SELECT
YEAR(SaleDate) AS Year
, MONTH(SaleDate) AS Month
, SalesRepID
, SUM(NetSales) AS TotalSales
, COUNT(*) AS TotalTransactions
FROM  vw_Sales_Detailed sd
WHERE YEAR(SaleDate) IN (2022, 2023, 2024)
GROUP BY YEAR(SaleDate)
, MONTH(SaleDate)
, SalesRepID)

, MonthlyTargets AS
(SELECT
SalesRepID
, TargetYear
, TargetMonth
, TargetAmount
FROM FactTargets)

SELECT
mt.SalesRepID, mt.TargetYear, mt.TargetMonth
, COALESCE(TotalSales, 0) AS TotalSales
, COALESCE(TotalTransactions, 0) AS TotalTransactions
, mt.TargetAmount
, COALESCE(TotalSales, 0) - mt.TargetAmount AS Variation
, COALESCE(TotalSales, 0) / NULLIF(mt.TargetAmount, 0) * 100 AS Realization
FROM MonthlyTargets mt
LEFT JOIN MonthlySales ms
ON ms.SalesRepID = mt.SalesRepID AND ms.Month = mt.TargetMonth AND ms.Year = mt.TargetYear
GO


