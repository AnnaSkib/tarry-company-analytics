/*
View: vw_Customer_Performance

Purpose:
Provides a customer value analysis based on historical sales performance.

Grain:
1 row = 1 customer

Includes:
- Customer ID and name
- Region name
- Total net sales
- Total number of transactions
- First purchase date
- Last purchase date
- Customer segmentation based on total net sales
*/

CREATE VIEW [dbo].[vw_Customer_Performance] AS

SELECT
c.CustomerID
, c.CustomerName AS Customer
, r.RegionName AS Region
, SUM(sd.NetSales) AS TotalNetSales
, COUNT(*) AS TotalTransactions
, MIN(sd.SaleDate) AS FirstPurchaseDate
, MAX(sd.SaleDate) AS LastPurchaseDate
, CASE
    WHEN SUM(sd.NetSales) >= 25000 THEN 'Strategic'
    WHEN SUM(sd.NetSales) >= 12800 THEN 'High Value'
    WHEN SUM(sd.NetSales) >= 4800 THEN 'Medium Value'
    ELSE 'Low Value'
END AS CustomerSegment
FROM DimCustomer c
INNER JOIN vw_Sales_Detailed sd
ON c.CustomerID = sd.CustomerID
INNER JOIN DimRegion r
ON c.RegionID = r.RegionID
WHERE YEAR(sd.SaleDate) IN (2022, 2023, 2024)
GROUP BY c.CustomerID, c.CustomerName, r.RegionName
GO


