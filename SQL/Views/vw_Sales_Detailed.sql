/*
View: vw_Sales_Detailed

Purpose:
Provides a detailed transactional view of sales data,
enriched with product and sales team information.

Grain:
1 row = 1 sales transaction

Includes:
- Transaction and customer identifiers
- Sales representative and product details
- Sales team information
- Quantity, unit price and discount
- Calculated gross sales, discount amount and net sales
*/

CREATE VIEW [dbo].[vw_Sales_Detailed] AS

SELECT
    f.SaleID
    , f.SaleDate
    , f.CustomerID
    , f.SalesRepID
    , f.ProductID
    , p.ProductName
    , p.TeamID
    , t.TeamName
    , f.Quantity
    , f.UnitPrice
    , f.Discount
    , f.Quantity * f.UnitPrice AS GrossSales
    , f.Quantity * f.UnitPrice * f.Discount AS DiscountAmount
    , f.Quantity * f.UnitPrice * (1 - f.Discount) AS NetSales
	FROM FactSales f
JOIN DimProducts p
    ON f.ProductID = p.ProductID
JOIN DimTeams t
    ON p.TeamID = t.TeamID
GO