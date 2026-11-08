/*
View: vw_Sales_By_Region_Monthly

Purpose:
Provides a monthly sales performance summary by region.

Grain:
1 row = 1 region + 1 year + 1 month

Includes:
- Region name
- Sales year and month
- Gross sales
- Net sales
- Total number of transactions
- Number of unique customers
- Percentage share of region net sales within the month
*/

CREATE VIEW [dbo].[vw_Sales_By_Region_Monthly] AS

WITH Detailed AS
(SELECT
     YEAR(sd.SaleDate) AS SalesYear
     , MONTH(sd.SaleDate) AS SalesMonth
     , r.RegionName AS Region
     , SUM(sd.GrossSales) AS GrossSales
     , SUM(sd.NetSales) AS NetSales
     , COUNT(*) AS TotalTransactions
     , COUNT(DISTINCT c.CustomerID) AS UniqueCustomers
    FROM DimRegion r
    INNER JOIN DimCustomer c
        ON r.RegionID = c.RegionID
    INNER JOIN vw_Sales_Detailed sd
        ON c.CustomerID = sd.CustomerID
    WHERE YEAR(sd.SaleDate) IN (2022, 2023, 2024)
    GROUP BY
      YEAR(sd.SaleDate)
      , MONTH(sd.SaleDate)
      , r.RegionName)

SELECT
    SalesYear
    , SalesMonth
    , Region
    , GrossSales
    , NetSales
    , TotalTransactions
    , UniqueCustomers
    , (NetSales / NULLIF(SUM(NetSales) OVER (PARTITION BY SalesYear, SalesMonth), 0)) * 100 AS NetSalesShare
FROM Detailed

GO


