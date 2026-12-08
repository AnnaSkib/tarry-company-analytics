-- 1. Regional Property Analysis
-- Compares each property type's share of purchasing customers
-- in each region with its share of regional net sales.

WITH RegionalPerformance AS
(SELECT
	r.RegionName
	, pt.PropertyTypeName
	, COUNT(DISTINCT c.CustomerID) AS CustomerCount
	, SUM(sd.NetSales) AS NetSales
FROM DimCustomer c
JOIN DimRegion r
ON c.RegionID = r.RegionID
JOIN DimPropertyType pt
ON c.PropertyTypeID = pt.PropertyTypeID
JOIN vw_Sales_Detailed sd
ON c.CustomerID = sd.CustomerID
WHERE YEAR(sd.SaleDate) IN (2022, 2023, 2024)
GROUP BY r.RegionName, pt.PropertyTypeName)

, RegionalTotals AS
(SELECT
	RegionName
	, SUM(CustomerCount) AS RegionalCustomerCount
	, SUM(NetSales) AS RegionalNetSales
FROM RegionalPerformance
GROUP BY RegionName)

, Finish AS
(SELECT
	rp.RegionName
	, rp.PropertyTypeName
	, rp.CustomerCount
	, rp.NetSales
	, CAST(100.0 * rp.CustomerCount / NULLIF(rt.RegionalCustomerCount, 0) AS DECIMAL(5,2)) AS CustomerSharePct
	, CAST(100.0 * rp.NetSales / NULLIF(rt.RegionalNetSales, 0) AS DECIMAL(5,2)) AS RegionalSalesSharePct
	, CAST(100.0 * rp.NetSales / NULLIF(rt.RegionalNetSales, 0) - 100.0 * rp.CustomerCount / NULLIF(rt.RegionalCustomerCount, 0) 
	AS DECIMAL(5,2)) AS SalesShareGapPct
	, DENSE_RANK() OVER (PARTITION BY rp.RegionName ORDER BY NetSales DESC) AS RegionalSalesRank
FROM RegionalPerformance rp
JOIN RegionalTotals rt
ON rp.RegionName = rt.RegionName)

SELECT * FROM Finish WHERE RegionalSalesRank <= 3