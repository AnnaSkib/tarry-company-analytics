/*
View: vw_Product_Performance

Purpose:
Provides a monthly sales performance summary by product.

Grain:
1 row = 1 product + 1 year + 1 month

Includes:
- Product name
- Sales year and month
- Gross sales
- Net sales
- Total number of transactions
- Average net transaction value
*/

CREATE VIEW [dbo].[vw_Product_Performance] AS

SELECT
YEAR(sd.SaleDate) AS Year
, MONTH(sd.SaleDate) AS Month
, p.ProductName AS Produkt
, SUM(sd.GrossSales) AS GrossSales
, SUM(sd.NetSales) AS NetSales
, COUNT(DISTINCT sd.SaleID) AS TotalTransactions
, SUM(sd.NetSales) / NULLIF(COUNT(DISTINCT sd.SaleID), 0) AS AverageTransactionValue
FROM DimProducts p
INNER JOIN vw_Sales_Detailed sd
ON p.ProductID = sd.ProductID
WHERE YEAR(sd.SaleDate) IN (2022, 2023, 2024)
GROUP BY YEAR(sd.SaleDate)
, MONTH(sd.SaleDate), p.ProductName
GO


