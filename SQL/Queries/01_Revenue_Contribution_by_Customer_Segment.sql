-- 1. Revenue contribution by customer segment
WITH SegmentRevenue AS
(SELECT
	CustomerSegment
	, COUNT(*) AS CustomerCount
	, SUM(TotalNetSales) AS SegmentNetSales
FROM vw_Customer_Performance
GROUP BY CustomerSegment)

SELECT
	CustomerSegment
	, SegmentNetSales
	, CustomerCount
	, CAST(SegmentNetSales * 100.0 / SUM(SegmentNetSales) OVER() AS DECIMAL(10,2)) AS RevenueSharePct
FROM SegmentRevenue
ORDER BY SegmentNetSales DESC;

-- 2. Customer value range by segment
SELECT
    CustomerSegment
	, AVG(TotalNetSales) AS AvgNetSales
    , MIN(TotalNetSales) AS MinNetSales
    , MAX(TotalNetSales) AS MaxNetSales
    , COUNT(*) AS CustomerCount
FROM vw_Customer_Performance
GROUP BY CustomerSegment
ORDER BY MIN(TotalNetSales) DESC;



