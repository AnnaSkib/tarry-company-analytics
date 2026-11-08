/*
View: vw_SalesRep_Performance

Purpose:
Provides an annual sales performance analysis by sales representative.

Grain:
1 row = 1 sales representative + 1 year

Includes:
- Sales representative ID and name
- Sales team
- Sales year
- Total net sales
- Total number of transactions
- Average transaction value
- Average net sales within the team
- Sales representative ranking within the team
- Difference between individual net sales and team average
*/

CREATE VIEW [dbo].[vw_SalesRep_Performance] AS

WITH Detailed AS
(SELECT 
sd.SalesRepID
, sd.TeamName AS Team
, sr.SalesRepName AS Employee
, YEAR(sd.SaleDate) AS Year
, SUM(sd.NetSales) AS TotalNet
, COUNT(*) AS TotalTransactions
FROM vw_Sales_Detailed sd
INNER JOIN DimSalesRep sr
ON sd.SalesRepID = sr.SalesRepID
WHERE YEAR(sd.SaleDate) IN (2022, 2023, 2024)
GROUP BY sd.SalesRepID, sd.TeamName, sr.SalesRepName, YEAR(sd.SaleDate))


SELECT
Year, SalesRepID, Team, Employee, TotalNet
, TotalNet/NULLIF(TotalTransactions, 0) AS AverageTransactionValue 
, AVG(TotalNet) OVER (PARTITION BY Team, Year) AS TeamAverageNetSales
, RANK() OVER(PARTITION BY Team, Year ORDER BY TotalNet DESC) AS Ranking
, TotalNet - AVG(TotalNet) OVER (PARTITION BY Team, Year) AS DifferenceFromTeamAverage
FROM Detailed
GO


