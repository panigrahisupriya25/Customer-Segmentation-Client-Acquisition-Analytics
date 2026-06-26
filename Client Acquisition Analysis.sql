

-- Leads by Lead Source
SELECT
Lead_Source,
COUNT(*) Total_Leads
FROM dataset
GROUP BY Lead_Source
ORDER BY Total_Leads DESC;

-- Won Deals by Lead Source
SELECT
Lead_Source,
COUNT(*) Won_Deals
FROM dataset
WHERE Deal_Status='Won'
GROUP BY Lead_Source
ORDER BY Won_Deals DESC;

-- Win Rate by Lead Source
SELECT Lead_Source,
ROUND(
100.0*
SUM(CASE WHEN Deal_Status='Won' THEN 1 ELSE 0 END)/
COUNT(*),2)
AS Win_Rate
FROM dataset
GROUP BY Lead_Source
ORDER BY Win_Rate DESC;

-- Revenue by Industry
SELECT Industry,
SUM(Revenue) Revenue
FROM dataset
GROUP BY Industry
ORDER BY Revenue DESC;

-- Industry with Highest Conversion
SELECT

Industry,

COUNT(*) Opportunities,

SUM(CASE
WHEN Deal_Status='Won'
THEN 1
ELSE 0
END) Won,

ROUND(

100.0*

SUM(CASE WHEN Deal_Status='Won' THEN 1 ELSE 0 END)

/COUNT(*)

,2)

Win_Rate

FROM dataset

GROUP BY Industry



ORDER BY Win_Rate DESC;