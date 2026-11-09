-- 1. Target realization and consistency by sales representative

SELECT
	tp.SalesRepID
	, sr.SalesRepName 
	, dt.TeamName AS Team
    , AVG(tp.Realization) AS AvgRealization
    , SUM(CASE WHEN tp.Realization >= 100 THEN 1 ELSE 0 END) AS MonthsOnTarget
    , SUM(CASE WHEN tp.Realization < 100 THEN 1 ELSE 0 END) AS MonthsBelowTarget
    , RANK() OVER (ORDER BY SUM(CASE WHEN tp.Realization >= 100 THEN 1 ELSE 0 END) DESC, AVG(Realization) DESC) AS PerformanceRank
FROM vw_Target_Performance tp
INNER JOIN DimSalesRep sr
ON tp.SalesRepID = sr.SalesRepID
INNER JOIN DimTeams dt
ON dt.TeamID = sr.TeamID
GROUP BY tp.SalesRepID, sr.SalesRepName, dt.TeamName
ORDER BY PerformanceRank;