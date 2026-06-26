

-- Average Sales Cycle
SELECT

AVG(DATEDIFF(DAY,
Lead_Date,
Close_Date))

AS Avg_Sales_Cycle

FROM dataset;

-- Sales Cycle by Service
SELECT

Service,

AVG(DATEDIFF(DAY,
Lead_Date,
Close_Date))

Sales_Cycle

FROM dataset

GROUP BY Service

ORDER BY Sales_Cycle DESC;

-- Sales Cycle by Industry
SELECT

Industry,

AVG(DATEDIFF(DAY,
Lead_Date,
Close_Date))

Sales_Cycle

FROM dataset

GROUP BY Industry

ORDER BY Sales_Cycle DESC;

-- Fastest Closed Deal
SELECT TOP 1 *

FROM dataset

ORDER BY

DATEDIFF(DAY,
Lead_Date,
Close_Date);

-- Longest Closed Deal
SELECT TOP 1 *

FROM dataset

ORDER BY

DATEDIFF(DAY,
Lead_Date,
Close_Date) DESC;

