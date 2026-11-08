/*
    View: vw_Sales_Discount_Performance

    Purpose:
    Provides a monthly discount performance analysis by sales representative and sales team.

    Grain:
    1 row = 1 sales representative + 1 year + 1 month

    Includes:
    - Sales representative and team name
    - Sales year and month
    - Total number of transactions
    - Number and percentage share of discounted transactions
    - Gross sales
    - Total discount amount
    - Net sales
    - Average discount rate
    - Discount ranking within the team for each month
*/

CREATE VIEW [dbo].[vw_Sales_Discount_Performance] AS

SELECT
    YEAR(s.SaleDate) AS Year
    , MONTH(s.SaleDate) AS Month
    , s.SalesRepID
    , sr.SalesRepName AS Employee
    , t.TeamName
    , COUNT(*) AS TotalTransactions
    , SUM(CASE
        WHEN s.Discount > 0 THEN 1
        ELSE 0
    END) AS DiscountedTransactions
    , CAST(SUM(CASE
        WHEN s.Discount > 0 THEN 1.0
        ELSE 0
    END) / NULLIF(COUNT(*), 0) AS DECIMAL(5,4)) AS DiscountedTransactionsShare
    , SUM(s.Quantity * s.UnitPrice) AS GrossSales
    , SUM(s.Quantity * s.UnitPrice * s.Discount) AS DiscountAmount
    , SUM(s.Quantity * s.UnitPrice * (1 - s.Discount)) AS NetSales
	, AVG(s.Discount) AS AverageDiscountRate
	, RANK() OVER (PARTITION BY YEAR(s.SaleDate), MONTH(s.SaleDate), t.TeamName ORDER BY AVG(s.Discount) DESC) AS DiscountRank
FROM FactSales s
INNER JOIN DimSalesRep sr
ON s.SalesRepID = sr.SalesRepID
INNER JOIN DimTeams t
ON sr.TeamID = t.TeamID
WHERE YEAR(s.SaleDate) IN (2022, 2023, 2024)
GROUP BY
    YEAR(s.SaleDate)
    , MONTH(s.SaleDate)
    , s.SalesRepID
    , sr.SalesRepName
    , t.TeamName
GO


