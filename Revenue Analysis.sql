

-- Revenue by Service
SELECT
Service,
SUM(Revenue) AS Total_Revenue
FROM dataset
GROUP BY Service
ORDER BY Total_Revenue DESC;

-- Revenue by Industry
SELECT
Industry,
SUM(Revenue) AS Total_Revenue
FROM dataset
GROUP BY Industry
ORDER BY Total_Revenue DESC;

-- Revenue by Lead Source
SELECT
Lead_Source,
SUM(Revenue) AS Total_Revenue
FROM dataset
GROUP BY Lead_Source
ORDER BY Total_Revenue DESC;

-- Average Deal Value by Service
SELECT
Service,
AVG(Proposal_Value) AS Avg_Deal_Value
FROM dataset
GROUP BY Service
ORDER BY Avg_Deal_Value DESC;

-- Highest Revenue Deal 
SELECT TOP 1 *
FROM dataset
ORDER BY Revenue DESC;

