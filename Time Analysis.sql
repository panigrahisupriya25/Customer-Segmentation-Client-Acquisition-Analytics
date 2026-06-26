

--Monthly Revenue
SELECT

YEAR(Close_Date) Year,

MONTH(Close_Date) Month,

SUM(Revenue) Revenue

FROM dataset

GROUP BY

YEAR(Close_Date),

MONTH(Close_Date)

ORDER BY

Year,

Month;


-- Monthly Won Deals
SELECT

YEAR(Close_Date),

MONTH(Close_Date),

COUNT(*) Won_Deals

FROM dataset

WHERE Deal_Status='Won'

GROUP BY

YEAR(Close_Date),

MONTH(Close_Date);

-- Monthly Opportunities
SELECT

YEAR(Lead_Date),

MONTH(Lead_Date),

COUNT(*) Opportunities

FROM dataset

GROUP BY

YEAR(Lead_Date),

MONTH(Lead_Date);

-- Average Revenue Per Month
SELECT

MONTH(Close_Date)[Month_Close_Date],

AVG(Revenue)[AVG Revenue]

FROM dataset

GROUP BY MONTH(Close_Date);

