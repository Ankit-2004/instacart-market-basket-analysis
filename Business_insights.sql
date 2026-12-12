-- BUSINESS INSIGHTS


USE Instacart_Analytics;
--==========================================================================================================================

--TOP 10 MOST ORDERED PRODUCTS

SELECT TOP 10
op.product_id, p.product_name,
COUNT(op.product_id) AS no_of_times_ordered
FROM order_products__prior AS op JOIN products AS p ON op.product_id = p.product_id
GROUP BY op.product_id , p.product_name
ORDER BY COUNT(op.product_id) desc;


--=========================================================================================

--TOP 10 MOST REORDERED PRODUCTS

SELECT TOP 10
op.product_id , 
p.product_name,
COUNT(CASE  WHEN op.reordered=1 THEN op.reordered ELSE NULL END) AS reordered_no_of_times
FROM order_products__prior AS op 
JOIN products AS p ON op.product_id = p.product_id
GROUP BY op.product_id ,p.product_name

ORDER BY COUNT(CASE  WHEN op.reordered=1 THEN op.reordered ELSE NULL END) DESC;


--==================================================================================================================================
-- TOP 10 DEPARTMENT WHICH HAVE TOP NUMBER OR ORDERS

SELECT TOP 10 
d.department_id , d.department , COUNT(op.order_id) AS no_of_purchases
FROM order_products__prior AS op 
JOIN products AS p ON op.product_id = p.product_id
JOIN departments AS d ON p.department_id = d.department_id
GROUP BY d.department_id , d.department
ORDER BY COUNT(op.order_id) DESC;


--============================================================================================================

-- TOP 10 DEPARTMENTS WITH HIGHEST REORDER RATE

SELECT  TOP 10
d.department_id ,
d.department ,
COUNT(op.order_id) AS total_purchases,
COUNT(CASE WHEN op.reordered = 1 THEN op.order_id ELSE NULL END) AS reordered_purchases,
CAST(ROUND(100.0*(1.0*COUNT(CASE WHEN op.reordered = 1 THEN op.order_id ELSE NULL END) / COUNT(op.order_id)),2) AS DECIMAL (10,2)) AS reorder_rate
FROM order_products__prior AS op 
JOIN products AS p ON op.product_id = p.product_id
JOIN departments AS d ON p.department_id = d.department_id
GROUP BY d.department , d.department_id
ORDER BY 100.0*(1.0*COUNT(CASE WHEN op.reordered = 1 THEN op.order_id ELSE NULL END) / COUNT(op.order_id)) DESC;

--=====================================================================================================================================================


--AVERAGE NO. OF PRODUCTS per ORDER
SELECT 
CAST(AVG(no_of_products_in_order) AS DECIMAL(10,2)) AS avg_product_count_per_ordder FROM (
SELECT 
order_id,
COUNT(product_id) AS no_of_products_in_order
FROM order_products__prior 
GROUP BY order_id) a;

--============================================================================================================================

--WHICH PRODUCTS HAVE HIGHEST REORDER RATE ?
SELECT TOP 10 * FROM (
SELECT
op.product_id , p.product_name , CAST(100*(1.0*COUNT(CASE WHEN op.reordered = 1 THEN op.product_id ELSE NULL END) / COUNT(op.product_id)) AS DECIMAL(10,2)) AS reorder_rate
FROM order_products__prior AS op JOIN products As p on op.product_id  = p.product_id
GROUP BY op.product_id , p.product_name
)a ORDER BY reorder_rate DESC;


--======================================================================================================================================
--LEAST ORDERED PRODUCTS LESS THAN 1000
SELECT * FROM (
SELECT 
op.product_id, p.product_name,
COUNT(op.product_id) AS no_of_times_ordered
FROM order_products__prior AS op JOIN products AS p ON op.product_id = p.product_id
GROUP BY op.product_id , p.product_name
 
) a WHERE no_of_times_ordered <= 1000
ORDER BY no_of_times_ordered;

--==============================================================================================================================

--WHICH PRODUCTS HAVE NEVER BEEN ORDERED ?

SELECT
p.product_id , p.product_name
FROM products AS p LEFT JOIN order_products__prior AS op ON p.product_id = op.product_id
GROUP BY p.product_id,product_name
HAVING COUNT(op.product_id) = 0;

--=======================================================================================================================================
--AISLE WITH MOST NUMBER OF PURCHASES (top 10)

SELECT TOP 10
p.aisle_id , COUNT(op.product_id) AS product_purchase_count
FROM order_products__prior AS op 
JOIN products AS p ON op.product_id = p.product_id
GROUP BY p.aisle_id
ORDER BY COUNT(op.product_id) DESC;

--===============================================================================================================================================
-- WHICH AISLES HAVE THE HIGHEST REORDER RATE?
SELECT TOP 10
p.aisle_id , CAST(100*(1.0*COUNT(CASE WHEN op.reordered = 1 THEN op.product_id ELSE NULL END)/COUNT(op.product_id)) AS DECIMAL (10,2)) AS reorder_rate
FROM order_products__prior AS op 
JOIN products AS p ON op.product_id = p.product_id
GROUP BY p.aisle_id
ORDER BY CAST(100*(1.0*COUNT(CASE WHEN op.reordered = 1 THEN op.product_id ELSE NULL END)/COUNT(op.product_id)) AS DECIMAL (10,2)) DESC;

--=========================================================================================================================================================

--WHICH PRODUCTS CONTRIBUTE THE MOST PURCHASES WITHIN EACH DEPARTMENT?

SELECT department_id,department,product_id AS most_sold_product_id,highest_purchase_count FROM (
SELECT 
d.department_id,
d.department,
p.product_id,

COUNT(op.product_id) AS highest_purchase_count,
DENSE_RANK () OVER (PARTITION BY d.department_id ORDER BY COUNT(op.product_id) DESC) AS rank_of_product
FROM order_products__prior AS op JOIN products As p ON op.product_id = p.product_id
JOIN departments AS d ON d.department_id = p.department_id
GROUP BY p.product_id , d.department_id  , d.department
)a WHERE rank_of_product = 1
ORDER BY department_id;



--=========================================================================================================================================================

--WHICH PRODUCTS CONTRIBUTE THE MOST PURCHASES WITHIN EACH DEPARTMENT?
SELECT department_id , department , product_id , product_name , numner_of_purchases FROM (
SELECT 
d.department_id,
d.department,
p.product_id , 
p.product_name,
COUNT(op.product_id) AS numner_of_purchases,

DENSE_RANK() OVER ( PARTITION BY d.department ORDER BY COUNT(op.product_id) DESC) AS rank_of_producct
FROM products AS p JOIN order_products__prior AS op ON p.product_id = op.product_id
JOIN departments AS d ON p.department_id  = d.department_id
GROUP BY d.department , p.product_id , d.department_id , p.product_name

) a WHERE rank_of_producct = 1
ORDER BY department_id ;

--==================================================================================================================================================

--HOW MANY ORDERS DOES EACH CUSTOMER PLACE ON AVERAGE?
SELECT AVG(no_of_orders) AS avg_no_of_orders_per_customer FROM (
SELECT 
o.user_id,
COUNT(o.order_id) AS no_of_orders
FROM orders AS o 
WHERE o.eval_set = 'prior'
GROUP BY o.user_id

) a;


--================================================================================================================================
--WHICH CUSTOMERS HAVE THE HIGHEST PRODUCT DIVERSITY (DISTINCT PRODUCTS PURCHASED)?


SELECT user_id , no_of_distinct_products  FROM (
SELECT 
user_id, no_of_distinct_products, DENSE_RANK () OVER (ORDER BY no_of_distinct_products DESC) AS rank_of_customer FROM (
SELECT 
o.user_id,
COUNT(DISTINCT op.product_id) AS no_of_distinct_products
FROM order_products__prior AS op JOIN orders AS o ON op.order_id  = o.order_id
GROUP BY o.user_id 
)a 
)b WHERE rank_of_customer  <= 100
ORDER BY rank_of_customer;



--===================================================================================================================

--HOW MANY ORDERS ARE PLACED ON EACH DAY OF THE WEEK?

SELECT 
order_day_of_week,
COUNT(order_id) AS order_count
FROM orders
WHERE eval_set = 'prior'
GROUP BY order_day_of_week
ORDER BY order_day_of_week;

--===========================================================================================================================

SELECT
order_hour_of_day,
COUNT(order_id) AS order_counts
FROM orders
WHERE eval_set = 'prior'
GROUP BY order_hour_of_day
ORDER BY DENSE_RANK() over(ORDER BY COUNT(order_id) DESC) , order_hour_of_day;


--============================================================================================================================================
--WHAT IS THE AVERAGE BASKET SIZE ON EACH DAY OF THE WEEK?

SELECT
order_day_of_week,
AVG(basket_size) AS avg_basket_size_on_day FROM ( SELECT 
op.order_id,
o.order_day_of_week,
COUNT(product_id) AS basket_size
FROM order_products__prior AS op JOIN orders AS o ON op.order_id = o.order_id
GROUP BY op.order_id , o.order_day_of_week
)a GROUP BY order_day_of_week
ORDER BY order_day_of_week;

--====================================================================================================================

SELECT 
o.order_number ,
CAST(100* (1.0*COUNT ( CASE WHEN op.reordered = 1 THEN o.order_id ELSE NULL END) / COUNT(o.order_id))AS DECIMAL (10,2)) AS reorder_rate
FROM orders o JOIN order_products__prior AS op ON o.order_id = op.order_id
GROUP BY o.order_number
ORDER BY o.order_number ;

--===========================================================================================================================================================================

--WHAT PERCENTAGE OF CUSTOMERS PLACE MORE THAN ONE ORDER?

WITH total_customers AS (
SELECT
COUNT(DISTINCT o.user_id) AS total_customers FROM orders o ),

customers_with_more_than_one_order AS(
SELECT 
user_id,
COUNT(order_id) AS total_orders
FROM orders
GROUP BY user_id
HAVING COUNT(order_id) > 1)
SELECT 100* (1.0*COUNT(a.user_id) / b.total_customers) AS percentage
FROM customers_with_more_than_one_order AS a CROSS JOIN total_customers AS b
GROUP BY b.total_customers;

--=======================================================================================================================================
