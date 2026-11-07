/*
View: vw_Sales_By_Team_Monthly

Purpose:
Provides a monthly sales performance summary by sales team.

Grain:
1 row = 1 sales team + 1 year + 1 month

Includes:
- Sales team name
- Sales year and month
- Gross sales
- Net sales
- Total number of transactions
- Percentage share of team net sales within the month
*/

CREATE VIEW [dbo].[vw_Sales_By_Team_Monthly] AS

WITH Detailed AS
(SELECT
     TeamName AS Team
     , YEAR(SaleDate) AS SalesYear
     , MONTH(SaleDate) AS SalesMonth
     , SUM(GrossSales) AS GrossSales
     , SUM(NetSales) AS NetSales
     , COUNT(*) AS TotalTransactions
    FROM vw_Sales_Detailed
    WHERE YEAR(SaleDate) IN (2022, 2023, 2024)
    GROUP BY
     TeamName
     , YEAR(SaleDate)
     , MONTH(SaleDate))

SELECT
    Team
    , SalesYear
    , SalesMonth
    , GrossSales
    , NetSales
    , TotalTransactions
    , (NetSales / NULLIF(SUM(NetSales) OVER (PARTITION BY SalesYear, SalesMonth), 0)) * 100 AS NetSalesShare
FROM Detailed
GO


