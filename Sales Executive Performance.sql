

-- Revenue by Sales Executive
SELECT
Sales_Executive,
SUM(Revenue) AS Total_Revenue
FROM dataset
GROUP BY Sales_Executive
ORDER BY Total_Revenue DESC;

-- Total Deals Handled
SELECT
Sales_Executive,
COUNT(*) AS Total_Deals
FROM dataset
GROUP BY Sales_Executive
ORDER BY Total_Deals DESC

-- Won Deals by Executive
SELECT
Sales_Executive,
COUNT(*) AS Won_Deals
FROM dataset
WHERE Deal_Status='Won'
GROUP BY Sales_Executive
ORDER BY Won_Deals DESC;

-- Win Rate by Executive
SELECT
Sales_Executive,

COUNT(*) Total_Deals,

SUM(CASE
WHEN Deal_Status='Won'
THEN 1
ELSE 0
END) Won_Deals,

ROUND(
100.0*
SUM(CASE WHEN Deal_Status='Won' THEN 1 ELSE 0 END)
/COUNT(*),2) AS Win_Rate

FROM dataset

GROUP BY Sales_Executive

ORDER BY Win_Rate DESC;

-- Average Deal Value by Executive
SELECT

Sales_Executive,

AVG(Proposal_Value) AS Avg_Deal_Value

FROM dataset

GROUP BY Sales_Executive

ORDER BY Avg_Deal_Value DESC;

