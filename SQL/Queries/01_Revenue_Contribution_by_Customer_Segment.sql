WITH SegmentRevenue AS
(SELECT
	CustomerSegment
	, SUM(TotalNetSales) AS SegmentNetSales
FROM vw_Customer_Performance
GROUP BY CustomerSegment)

SELECT
	CustomerSegment
	, SegmentNetSales
	, CAST(SegmentNetSales * 100.0 / SUM(SegmentNetSales) OVER() AS DECIMAL(10,2)) AS RevenueSharePct
FROM SegmentRevenue
ORDER BY SegmentNetSales DESC;




