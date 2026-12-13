-- 1. Renewal conversion rate by discount group
-- Compares renewal conversion rates across discount groups
-- for the full period and individual years.

WITH RenewalData AS
(SELECT
	YEAR(DueDate) AS RenewalYear
	, CASE
    WHEN DiscountOffered = 0 THEN 'No Discount'
    WHEN DiscountOffered > 0 AND DiscountOffered <= 0.05 THEN 'Low Discount'
    WHEN DiscountOffered > 0.05 AND DiscountOffered <= 0.10 THEN 'Medium Discount'
    WHEN DiscountOffered > 0.10 AND DiscountOffered <= 0.20 THEN 'High Discount'
    ELSE 'Other'
END AS DiscountGroup
	, Outcome
FROM FactRenewalOpportunities
WHERE YEAR(DueDate) IN (2022, 2023, 2024))

, GroupedResults AS
(SELECT
	RenewalYear
	, DiscountGroup
	, COUNT(*) AS TotalOpportunities
	, SUM(CASE WHEN Outcome = 'Renewed' THEN 1 ELSE 0 END) AS SuccessfulRenewals
	, SUM(CASE WHEN Outcome = 'NotRenewed' THEN 1 ELSE 0 END) AS FailedRenewals
FROM RenewalData
WHERE DiscountGroup IS NOT NULL
GROUP BY RenewalYear, DiscountGroup

    UNION ALL

SELECT
	NULL AS RenewalYear
	, DiscountGroup
	, COUNT(*) AS TotalOpportunities
	, SUM(CASE WHEN Outcome = 'Renewed' THEN 1 ELSE 0 END) AS SuccessfulRenewals
	, SUM(CASE WHEN Outcome = 'NotRenewed' THEN 1 ELSE 0 END) AS FailedRenewals
FROM RenewalData
WHERE DiscountGroup IS NOT NULL
GROUP BY DiscountGroup)

SELECT
    CASE
	WHEN RenewalYear IS NULL THEN '2022-2024' ELSE CAST(RenewalYear AS VARCHAR(4)) END AS Period
    , DiscountGroup
    , TotalOpportunities
    , SuccessfulRenewals
    , FailedRenewals
    , CAST(100.0 * SuccessfulRenewals / NULLIF(TotalOpportunities, 0) AS DECIMAL(5,2)) AS ConversionRate
FROM GroupedResults
ORDER BY
    CASE WHEN RenewalYear IS NULL THEN 0 ELSE 1 END
    , RenewalYear
    , CASE DiscountGroup
	WHEN 'No Discount' THEN 1
	WHEN 'Low Discount' THEN 2
	WHEN 'Medium Discount' THEN 3
	WHEN 'High Discount' THEN 4
	END;