USE student_db;
SHOW TABLES;
SELECT * FROM students limit 20;

-- Q1 total revenue genrate by male vs female customers --

SELECT gender, SUM(purchase_amount) AS revenue
FROM students
GROUP BY gender;

-- Q2 customer use discount but still spent more then average purchase -- 

-- Q2: Customers who used a discount but still spent more than the average purchase amount

SELECT customer_id, purchase_amount
FROM students
WHERE discount_applied = 'Yes'AND purchase_amount >= (SELECT AVG(purchase_amount)FROM students);
  
-- Q3 top 5 product to use highest average review --

SELECT item_purchased,ROUND(AVG(review_rating), 2) AS `Average Product Rating`
from students
group by item_purchased
order by avg(review_rating) desc
limit 5;

-- Q4 average purchase amount between standard and express shipping -- 

select shipping_type,
round(avg(purchase_amount),2)
from students
where shipping_type in ('standard','express')
group by shipping_type;

-- Q5 customer subscribe more and howmany customer have subscribe and non-subscribe -- 

SELECT
    subscription_status,
    COUNT(customer_id) AS total_customers,
    ROUND(AVG(purchase_amount), 2) AS avg_spend,
    ROUND(SUM(purchase_amount), 2) AS total_revenue 
FROM students 
GROUP BY subscription_status
ORDER BY total_revenue DESC, avg_spend DESC;


-- Q6 top 5 product on highest purchase and discount applied -- 

SELECT item_purchased, purchase_amount, discount_applied
FROM students
WHERE discount_applied = 'Yes'
ORDER BY purchase_amount DESC
LIMIT 5;

-- Q7 customer segment into new , loyalty and returning based on their total number on previous purchase and count of each other

SELECT
    CASE
        WHEN previous_purchases = 0 THEN 'New'
        WHEN previous_purchases BETWEEN 1 AND 5 THEN 'Returning'
        ELSE 'Loyal'
    END AS customer_segment,
    COUNT(customer_id) AS total_customers
FROM students
GROUP BY customer_segment;


-- Q8 Top 3 product on each category -- 

SELECT
    category,
    item_purchased,
    total_revenue
FROM (
    SELECT
        category,
        item_purchased,
        SUM(purchase_amount) AS total_revenue,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY SUM(purchase_amount) DESC
        ) AS rn
    FROM students
    GROUP BY category, item_purchased
) AS ranked_products
WHERE rn <= 3
ORDER BY category, total_revenue DESC;

-- Q9 customer who are repeted to buyers -- 

SELECT
    customer_id,
    previous_purchases
FROM students
WHERE previous_purchases > 1
limit 5;

-- Q10 what is the revenue cotribution on each age group

SELECT age_group,SUM(purchase_amount) AS total_revenue
FROM students
GROUP BY age_group
ORDER BY total_revenue DESC;


SELECT VERSION();