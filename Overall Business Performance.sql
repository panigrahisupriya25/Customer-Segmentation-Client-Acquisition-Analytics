
-- Total Revenue
SELECT
SUM(Revenue) AS Total_Revenue
FROM dataset;

-- Total Opportunities
SELECT
COUNT(*) AS Total_Opportunities
FROM dataset;

-- Won Deals
SELECT
COUNT(*) AS Won_Deals
FROM dataset
WHERE Deal_Status='Won';

-- Lost Deals
SELECT
COUNT(*) AS Lost_Deals
FROM dataset
WHERE Deal_Status='Lost';

-- Win Rate
SELECT
ROUND(
100.0 *
SUM(CASE
WHEN Deal_Status='Won' THEN 1
ELSE 0
END)
/
COUNT(*),2
) AS Win_Rate
FROM dataset;
