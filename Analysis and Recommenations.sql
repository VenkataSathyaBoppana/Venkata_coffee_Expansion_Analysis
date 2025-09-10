-- VENKATA_COFFEE -- DATA ANALYSIS

SELECT * FROM CITY 

SELECT * FROM products

SELECT * FROM customers

SELECT * FROM sales


-- REPORTS & ANALYSIS

-- 1.COFFEE CONSUMERS COUNT

-- How many people in each city are estimated to consume coffee, given that 25% of the population does?

SELECT 
      city_name,
	  population 
FROM city
ORDER BY population DESC;


SELECT 
      city_name,
	  (population * 0.25),
	  city_rank
FROM city
ORDER BY population DESC;

-- FINAL QUERY

SELECT 
      city_name,
	  round((population * 0.25)/1000000,2) as coffee_consumers_in_millions,
	  city_rank
FROM city
ORDER BY population DESC;

--2. TOTAL REVENUE FROM COFFEE SALES

-- What is the total revenue generated from coffee sales across all cities in the last quarter of 2023?


SELECT * ,
     EXTRACT (YEAR FROM sale_date) AS YEAR,
     EXTRACT (QUARTER FROM sale_date) AS QTR
FROM SALES;
   

SELECT * ,
     EXTRACT (YEAR FROM sale_date) AS YEAR,
     EXTRACT (QUARTER FROM sale_date) AS QTR
FROM SALES
WHERE 
     EXTRACT (YEAR FROM sale_date) = 2023
	 AND
     EXTRACT (QUARTER FROM sale_date) = 4 ;

	 

-- FINAL QUERY


SELECT 
	ci.city_name,
	SUM(s.total) as total_revenue
FROM sales as s
JOIN customers as c
ON s.customer_id = c.customer_id
JOIN city as ci
ON ci.city_id = c.city_id
WHERE 
	EXTRACT(YEAR FROM s.sale_date)  = 2023
	AND
	EXTRACT(quarter FROM s.sale_date) = 4
GROUP BY 1
ORDER BY 2 DESC;


-- 3.SALES COUNT FOR EACH PRODUCT

-- How many units of each coffee product have been sold?

SELECT * FROM products
SELECT* FROM sales

SELECT*
FROM products as p
LEFT JOIN 
SALES as s
ON s.product_id = p.product_id;

--  FINAL QUERY

SELECT
      p.product_name,
	  count(s.sale_id) as Total_orders
FROM products as p
LEFT JOIN 
SALES as s
ON s.product_id = p.product_id
GROUP BY 1
ORDER BY 2 DESC;


-- 4.AVERAGE SALES AMOUNT PER CITY

-- What is the average sales amount per customer in each city?


-- So basically we need city and total sale
-- And number of customers in each thses city


SELECT 
	ci.city_name,
	SUM(s.total) as total_revenue,
	COUNT(DISTINCT s.customer_id) as total_customers
FROM sales as s
JOIN customers as c
ON s.customer_id = c.customer_id
JOIN city as ci
ON ci.city_id = c.city_id
GROUP BY 1
ORDER BY 2 DESC;


--  FINAL QUERY

SELECT 
	ci.city_name,
	SUM(s.total) as total_revenue,
	COUNT(DISTINCT s.customer_id) as total_customers,
	Round(
    SUM(s.total):: numeric
	/COUNT(DISTINCT s.customer_id):: numeric
	,2) as Avg_sale_per_customer
FROM sales as s
JOIN customers as c
ON s.customer_id = c.customer_id
JOIN city as ci
ON ci.city_id = c.city_id
GROUP BY 1
ORDER BY 2 DESC ;


-- 5.CITY POPULATION AND  COFFEE CONSUMERS(25%)

-- Provide a list of cities along with their populations and estimated coffee consumers.
-- return city_name, total current cx, estimated coffee consumers (25%)

SELECT * FROM city ;

SELECT
      city_name,
	  round((population * 0.25)/1000000,2) as coffee_consumers_in_millions
	  
FROM city;

SELECT
      ci.city_name,
	  count(DISTINCT c.customer_id) as unique_customers
FROM Sales as S
JOIN Customers as c
on c.customer_id = S.customer_id
JOIN city as ci
on ci.city_id = c.city_id
GROUP BY 1


-- (USING CTE)
-- Helps breaking down complex queries into smaller parts.

WITH City_table AS
(
      SELECT
      city_name,
	  round((population * 0.25)/1000000,2) as coffee_consumers_in_millions
	  
      FROM city;
)
AS
Customers_table
(
      SELECT
      ci.city_name,
	  count(DISTINCT c.customer_id) as unique_customers
      FROM Sales as S
      JOIN Customers as c
      on c.customer_id = S.customer_id
      JOIN city as ci
      on ci.city_id = c.city_id
      GROUP BY 1
)


--   FINAL QUERY 


WITH City_table AS
(
      SELECT
      city_name,
	  round((population * 0.25)/1000000,2) as coffee_consumers_in_millions
	  
      FROM city
),

Customers_table

AS
(
      SELECT
      ci.city_name,
	  count(DISTINCT c.customer_id) as unique_customers
      FROM Sales as S
      JOIN Customers as c
      on c.customer_id = S.customer_id
      JOIN city as ci
      on ci.city_id = c.city_id
      GROUP BY 1
)

SELECT 
      cust.city_name ,
      ct.coffee_consumers_in_millions as consumers_in_millions,
	  cust.unique_customers
FROM city_table as ct
JOIN 
customers_table as cust
on cust.city_name = ct.city_name 


-- 6.AVERAGE SALE VS RENT 

-- Now need to find each city and their average sale per customer and average rent per customer 




SELECT 
	ci.city_name,
	COUNT(DISTINCT s.customer_id) as total_customers,
	Round(
    SUM(s.total):: numeric
	/COUNT(DISTINCT s.customer_id):: numeric
	,2) as Avg_sale_per_customer
FROM sales as s
JOIN customers as c
ON s.customer_id = c.customer_id
JOIN city as ci
ON ci.city_id = c.city_id
GROUP BY 1
ORDER BY 2 DESC ;

-- will use cte making existing as city_table and creating new cte

WITH city_table
as

(
  SELECT 
	   ci.city_name,
	   SUM(s.total) as total_revenue,
	   COUNT(DISTINCT s.customer_id) as total_customers,
	   Round(
       SUM(s.total):: numeric
	   /COUNT(DISTINCT s.customer_id):: numeric
	  ,2) as Avg_sale_per_customer
      FROM sales as s
      JOIN customers as c
      ON s.customer_id = c.customer_id
      JOIN city as ci
      ON ci.city_id = c.city_id
      GROUP BY 1
      ORDER BY 2 DESC ;
),

City_rent
AS
(
SELECT 
      City_name,
	  estimated_rent
FROM  city
);


-- FINAL QUERY



WITH city_table
as

(
  SELECT 
	   ci.city_name,
	   SUM(s.total) as total_revenue,
	   COUNT(DISTINCT s.customer_id) as total_customers,
	   Round(
       SUM(s.total):: numeric
	   /COUNT(DISTINCT s.customer_id):: numeric
	  ,2) as Avg_sale_per_customer
      FROM sales as s
      JOIN customers as c
      ON s.customer_id = c.customer_id
      JOIN city as ci
      ON ci.city_id = c.city_id
      GROUP BY 1
      ORDER BY 2 DESC 
),

City_rent
AS
(
SELECT 
      City_name,
	  estimated_rent
FROM  city
)

SELECT
      cir.City_name,
	  cir.estimated_rent,
	  ct.total_customers,
      ct.Avg_sale_per_customer,
      round(cir.estimated_rent::numeric/ct.total_customers ::numeric
	  , 2) as Avg_rent_per_customer
From City_rent as cir
Join city_table as ct
ON cir. City_name = ct.city_name ;




-- Market Potential Analysis

-- -- Identify top 3 city based on highest sales, return city name, total sale, total rent, total customers, estimated coffee consumer


WITH city_table
as

(
  SELECT 
	   ci.city_name,
	   SUM(s.total) as total_revenue,
	   COUNT(DISTINCT s.customer_id) as total_customers,
	   Round(
       SUM(s.total):: numeric
	   /COUNT(DISTINCT s.customer_id):: numeric
	  ,2) as Avg_sale_per_customer
      FROM sales as s
      JOIN customers as c
      ON s.customer_id = c.customer_id
      JOIN city as ci
      ON ci.city_id = c.city_id
      GROUP BY 1
      ORDER BY 2 DESC 
),

City_rent
AS
(
SELECT 
      City_name,
	  estimated_rent
FROM  city
)

SELECT
      cir.City_name,
      total_revenue,
	  cir.estimated_rent,
	  ct.total_customers,
      ct.Avg_sale_per_customer,
      round(cir.estimated_rent::numeric/ct.total_customers ::numeric
	  , 2) as Avg_rent_per_customer
From City_rent as cir
Join city_table as ct
ON cir. City_name = ct.city_name ;


-- I think we need to find estimated coffee consumer too 





WITH city_table
as

(
  SELECT 
	   ci.city_name,
	   SUM(s.total) as total_revenue,
	   COUNT(DISTINCT s.customer_id) as total_customers,
	   Round(
       SUM(s.total):: numeric
	   /COUNT(DISTINCT s.customer_id):: numeric
	  ,2) as Avg_sale_per_customer
      FROM sales as s
      JOIN customers as c
      ON s.customer_id = c.customer_id
      JOIN city as ci
      ON ci.city_id = c.city_id
      GROUP BY 1
      ORDER BY 2 DESC 
),

City_rent
AS
(
SELECT 
      City_name,
	  estimated_rent,
	  round((population * 0.25)/1000000,2) as coffee_consumers_in_millions	  
FROM  city
)

SELECT
      cir.City_name,
      total_revenue,
	  coffee_consumers_in_millions,
	  cir.estimated_rent,
	  ct.total_customers,
      ct.Avg_sale_per_customer,
      round(cir.estimated_rent::numeric/ct.total_customers ::numeric
	  , 2) as Avg_rent_per_customer
From City_rent as cir
Join city_table as ct
ON cir. City_name = ct.city_name ;


-- Lets Filter by Total_revenue



WITH city_table
as

(
  SELECT 
	   ci.city_name,
	   SUM(s.total) as total_revenue,
	   COUNT(DISTINCT s.customer_id) as total_customers,
	   Round(
       SUM(s.total):: numeric
	   /COUNT(DISTINCT s.customer_id):: numeric
	  ,2) as Avg_sale_per_customer
      FROM sales as s
      JOIN customers as c
      ON s.customer_id = c.customer_id
      JOIN city as ci
      ON ci.city_id = c.city_id
      GROUP BY 1
      ORDER BY 2 DESC 
),

City_rent
AS
(
SELECT 
      City_name,
	  estimated_rent,
	  round((population * 0.25)/1000000,2) as coffee_consumers_in_millions	  
FROM  city
)

SELECT
      cir.City_name,
      total_revenue,
	  coffee_consumers_in_millions,
	  cir.estimated_rent,
	  ct.total_customers,
      ct.Avg_sale_per_customer,
      round(cir.estimated_rent::numeric/ct.total_customers ::numeric
	  , 2) as Avg_rent_per_customer
From City_rent as cir
Join city_table as ct
ON cir. City_name = ct.city_name 
ORDER BY 2 DESC ;












