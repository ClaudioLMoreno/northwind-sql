-- ==========================================
-- DAY 1: NORTHWIND SQL PRACTICE CHALLENGES
-- =====

-- overall tables
select * from products limit 5;
select * from order_details limit 5;
select * from customers;
select * from orders;

--Group columns into a single row per table
SELECT 
    table_schema,
    table_name,
    STRING_AGG(column_name || ' (' || data_type || ')', ', ' ORDER BY ordinal_position) AS columns
FROM information_schema.columns
WHERE table_schema NOT IN ('pg_catalog', 'information_schema')
GROUP BY table_schema, table_name
ORDER BY table_schema, table_name;

-- Challenge 1: High-Value Products
-- Find all active (non-discontinued) products that cost more than $30.
-- Return: product_name, unit_price, and units_in_stock, sorted by unit_price descending.
select 
	product_name,unit_price,units_in_stock 
from 
	products
where 
	unit_price>30
order by 
	unit_price desc
;


-- Challenge 2: Orders by Country
-- Count how many total orders have been shipped to each ship_country.
-- Filter to only show countries with more than 20 orders, sorted highest to lowest.
select 
ship_country,count(*) as total_orders
from orders
group by ship_country
having count(*)>20
order by total_orders desc
;

-- Challenge 3: Employee Sales Performance
-- List every employee's full name (first_name + last_name), title, and total number of orders they handled.
-- Make sure employees with 0 orders (if any) still appear in the results.
select 
	concat(e.first_name,' ',e.last_name) as full_name,
	e.title as title,
	count(o.order_id) as total_orders
from employees e
left join orders o on o.employee_id = e.employee_id
group by e.employee_id, e.first_name, e.last_name, e.title
order by total_orders desc
;

-- Challenge 4: Top 5 Best-Selling Products by Revenue
-- Calculate total revenue (unit_price * quantity * (1 - discount)) for each product using order_details and products.
-- Return the top 5 products rounded to 2 decimal places.

select
    p.product_name,
    round(sum(od.unit_price * od.quantity * (1 - od.discount))::numeric, 2) as total_revenue
from products p
join order_details od on p.product_id = od.product_id
group by p.product_id, p.product_name
order by total_revenue desc
limit 5;

-- Challenge 5: VIP Customers in Germany or France
-- Find customers located in 'Germany' or 'France' who have placed at least 10 orders.
-- Return: company_name, country, total_orders, and the date of their most recent order.
select 
	c.company_name,
	c.country,
	max(o.order_date) as latest_order,
	count(o.order_id) as total_orders
from customers c
join orders o on c.customer_id=o.customer_id
where c.country in ('Germany','France')
group by c.customer_id,c.company_name,c.country
having count(o.order_id)>=10
order by total_orders desc;
