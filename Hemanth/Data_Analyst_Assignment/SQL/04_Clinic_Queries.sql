use hemanth;

/* 1)Find the revenue we got from each sales channel in a given year*/

SELECT 
    sales_channel,
    SUM(amount) AS revenue
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY sales_channel;

/* 2)Find top 10 the most valuable customers for a given year */
SELECT 
    cs.uid,
    c.name,
    SUM(cs.amount) AS total_spent
FROM clinic_sales cs
JOIN customer c ON c.uid = cs.uid
WHERE YEAR(cs.datetime) = 2021
GROUP BY cs.uid, c.name
ORDER BY total_spent DESC
LIMIT 10;


/* 3)Find month wise revenue, expense, profit , status (profitable / not-profitable) for a given year*/
SELECT 
    m.month,
    COALESCE(r.revenue, 0) AS revenue,
    COALESCE(e.expense, 0) AS expense,
    COALESCE(r.revenue, 0) - COALESCE(e.expense, 0) AS profit,
    CASE 
        WHEN COALESCE(r.revenue, 0) - COALESCE(e.expense, 0) >= 0 
        THEN 'profitable' 
        ELSE 'not-profitable' 
    END AS status
FROM 
    (SELECT 1 AS month UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION 
     SELECT 5 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION 
     SELECT 9 UNION SELECT 10 UNION SELECT 11 UNION SELECT 12) m
LEFT JOIN (
    SELECT MONTH(datetime) AS month, SUM(amount) AS revenue
    FROM clinic_sales
    WHERE YEAR(datetime) = 2021
    GROUP BY MONTH(datetime)
) r ON r.month = m.month
LEFT JOIN (
    SELECT MONTH(datetime) AS month, SUM(amount) AS expense
    FROM expenses
    WHERE YEAR(datetime) = 2021
    GROUP BY MONTH(datetime)
) e ON e.month = m.month
ORDER BY m.month;

/*4) For each city find the most profitable clinic for a given month */
WITH rev AS (
    SELECT cid, SUM(amount) AS revenue
    FROM clinic_sales
    WHERE YEAR(datetime) = 2021 AND MONTH(datetime) = 10
    GROUP BY cid
),
exp AS (
    SELECT cid, SUM(amount) AS expense
    FROM expenses
    WHERE YEAR(datetime) = 2021 AND MONTH(datetime) = 10
    GROUP BY cid
),
profit AS (
    SELECT 
        c.cid,
        cl.city,
        COALESCE(r.revenue,0) - COALESCE(e.expense,0) AS profit
    FROM clinics cl
    JOIN clinics c ON c.cid = cl.cid
    LEFT JOIN rev r ON r.cid = c.cid
    LEFT JOIN exp e ON e.cid = c.cid
)
SELECT city, cid, profit
FROM (
    SELECT 
        city, cid, profit,
        ROW_NUMBER() OVER (PARTITION BY city ORDER BY profit DESC) AS rn
    FROM profit
) x
WHERE rn = 1;

/* 5)For each state find the second least profitable clinic for a given month */
WITH rev AS (
    SELECT cid, SUM(amount) AS revenue
    FROM clinic_sales
    WHERE YEAR(datetime) = 2021 AND MONTH(datetime) = 10
    GROUP BY cid
),
exp AS (
    SELECT cid, SUM(amount) AS expense
    FROM expenses
    WHERE YEAR(datetime) = 2021 AND MONTH(datetime) = 10
    GROUP BY cid
),
profit AS (
    SELECT 
        cl.cid,
        cl.state,
        COALESCE(r.revenue,0) - COALESCE(e.expense,0) AS profit
    FROM clinics cl
    LEFT JOIN rev r ON r.cid = cl.cid
    LEFT JOIN exp e ON e.cid = cl.cid
)
SELECT state, cid, profit
FROM (
    SELECT 
        state,
        cid,
        profit,
        ROW_NUMBER() OVER (PARTITION BY state ORDER BY profit ASC) AS rn
    FROM profit
) x
WHERE rn = 2;
