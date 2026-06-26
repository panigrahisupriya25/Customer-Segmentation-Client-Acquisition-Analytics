

-- Revenue Category
SELECT

Opportunity_ID,

Revenue,

CASE

WHEN Revenue>=500000 THEN 'High'

WHEN Revenue>=250000 THEN 'Medium'

ELSE 'Low'

END Revenue_Category

FROM dataset;

-- Top 3 Revenue Deals
SELECT *

FROM

(

SELECT *,

ROW_NUMBER() OVER

(ORDER BY Revenue DESC)

RN

FROM dataset

)x

WHERE RN<=3;

-- Rank Sales Executives
SELECT

Sales_Executive,

SUM(Revenue),

RANK() OVER

(ORDER BY SUM(Revenue) DESC)

Rank_

FROM dataset

GROUP BY Sales_Executive;

-- Top Performing Services
WITH ServiceRevenue AS

(

SELECT

Service,

SUM(Revenue) Revenue

FROM dataset

GROUP BY Service

)

SELECT *

FROM ServiceRevenue

ORDER BY Revenue DESC;

-- Executives Above Average Revenue
SELECT

Sales_Executive,

SUM(Revenue) Revenue

FROM dataset

GROUP BY Sales_Executive

HAVING SUM(Revenue) >

(

SELECT AVG(Revenue)

FROM dataset

);

--