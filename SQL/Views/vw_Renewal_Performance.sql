/*
View: vw_Renewal_Performance

Purpose:
Provides a monthly renewal performance analysis for the Customer Retention team.

Grain:
1 row = 1 sales representative + 1 year + 1 month

Includes:
- Sales representative ID and employee name
- Renewal year and month
- Total number of renewal opportunities
- Number of successful renewals
- Renewal conversion rate (%)
*/

CREATE VIEW [dbo].[vw_Renewal_Performance] AS

SELECT
    YEAR(ro.DueDate) AS Year
    , MONTH(ro.DueDate) AS Month
    , ro.SalesRepID
    , sr.SalesRepName AS Employee
    , COUNT(*) AS TotalOpportunities
    , SUM(CASE
        WHEN ro.Outcome = 'Renewed' THEN 1
        ELSE 0
    END) AS SuccessfulRenewals
    , CAST(SUM(CASE
        WHEN ro.Outcome = 'Renewed' THEN 1.0
        ELSE 0
    END) / NULLIF(COUNT(*), 0) AS DECIMAL(5,4)) * 100 AS ConversionRate
FROM FactRenewalOpportunities ro
INNER JOIN DimSalesRep sr
ON ro.SalesRepID = sr.SalesRepID
INNER JOIN DimTeams t
ON sr.TeamID = t.TeamID
WHERE t.TeamName = 'Customer Retention'
AND YEAR(ro.DueDate) IN (2022, 2023, 2024)
GROUP BY
    YEAR(ro.DueDate)
    , MONTH(ro.DueDate)
    , ro.SalesRepID
    , sr.SalesRepName

GO


