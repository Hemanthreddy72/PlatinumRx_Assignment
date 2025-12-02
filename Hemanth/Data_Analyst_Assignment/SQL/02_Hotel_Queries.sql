use hemanth;

/* 1)For every user in the system, get the user_id and last booked room_no*/
select 
	u.user_id ,b.booking_date,b.room_no 
from 
	users u 
inner join 
	bookings b 
on 
	u.user_id =b.user_id 
where b.booking_date=(
	select max(booking_date)
    from bookings
    where user_id=u.user_id
);


/* 2)Get booking_id and total billing amount of every booking created in November, 2021*/
SELECT 
    b.booking_id,
    SUM(bc.item_quantity * i.item_rate) AS total_amount
FROM bookings b
JOIN booking_commercials bc ON b.booking_id = bc.booking_id
JOIN items i ON bc.item_id = i.item_id
WHERE b.booking_date >= '2021-11-01' 
  AND b.booking_date < '2021-12-01'
GROUP BY b.booking_id;


/* 3)Get bill_id and bill amount of all the bills raised in October, 2021 having bill amount >1000*/
SELECT 
    bc.bill_id,
    SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE bc.bill_date >= '2021-10-01'
  AND bc.bill_date < '2021-11-01'
GROUP BY bc.bill_id
HAVING SUM(bc.item_quantity * i.item_rate) > 1000;


/* 4) Determine the most ordered and least ordered item of each month of year 2021 */

WITH monthly_item_totals AS (
    SELECT
        DATE_FORMAT(bc.bill_date, '%Y-%m') AS month,
        bc.item_id,
        i.item_name,
        SUM(bc.item_quantity) AS total_quantity
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY month, bc.item_id
),
ranked_items AS (
    SELECT
        month,
        item_id,
        item_name,
        total_quantity,
        RANK() OVER (PARTITION BY month ORDER BY total_quantity DESC) AS rank_desc,
        RANK() OVER (PARTITION BY month ORDER BY total_quantity ASC) AS rank_asc
    FROM monthly_item_totals
)
SELECT 
    month,
    item_name AS most_ordered_item,
    total_quantity AS most_ordered_qty,
    (SELECT item_name FROM ranked_items r2 
     WHERE r2.month = r1.month AND r2.rank_asc = 1) AS least_ordered_item,
    (SELECT total_quantity FROM ranked_items r2 
     WHERE r2.month = r1.month AND r2.rank_asc = 1) AS least_ordered_qty
FROM ranked_items r1
WHERE rank_desc = 1
ORDER BY month;

/* 5)Find the customers with the second highest bill value of each month of year 2021  */
WITH bill_totals AS (
    SELECT
        bc.bill_id,
        b.user_id,
        u.name,
        DATE_FORMAT(bc.bill_date, '%Y-%m') AS month,
        SUM(bc.item_quantity * i.item_rate) AS bill_amount
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    JOIN bookings b ON bc.booking_id = b.booking_id
    JOIN users u ON b.user_id = u.user_id
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY month, bc.bill_id, b.user_id, u.name
),
ranked_bills AS (
    SELECT
        *,
        RANK() OVER (PARTITION BY month ORDER BY bill_amount DESC) AS rank_desc
    FROM bill_totals
)
SELECT
    month,
    name AS customer_name,
    bill_id,
    bill_amount
FROM ranked_bills
WHERE rank_desc = 2
ORDER BY month;