-- 1.Write a query to select the customer names and their corresponding cities
select customer_name,customer_city 
from customers;

-- 2.Write a query to display the order ID, order date, and total amount for all orders.
select order_id,order_date,total_amount 
from orders;

-- 3.Write a query to list all products that belong to the category "Electronics".
select product_name,category 
from products 
where category = "Electronics"; 

-- 4.Write a query to find the total amount spent by each customer.
select c.customer_name,o.total_amount 
from customers c 
join orders o on c.customer_id = o.customer_id;
-- or
SELECT c.customer_name, SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name;

-- 5.Write a query to count the number of orders placed by customers in each city.
select customer_city,count(customer_id) from customers group by customer_city;
-- or
SELECT c.customer_city, COUNT(o.order_id) AS number_of_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_city;

-- 6.Write a query to find the average quantity ordered for each product.
select p.product_name,avg(quantity) 
from products p join orderdetails od 
on p.product_id = od.product_id 
group by p.product_name;

-- 7.Write a query to rank the products by price and list the top 5 most expensive ones.
select product_name,price,
rank() over(order by price desc) as expensive 
from products limit 5;

-- 8.Write a query to rank customers based on their total spending.
select c.customer_name,o.total_amount, 
rank() over(order by total_amount desc) as spending
from orders o 
join customers c on o.customer_id = c.customer_id;

-- 9.Write a query to find customers who have placed orders above the average order amount.
select c.customer_name,avg(total_amount) as avg_total_spending 
from orders o 
join customers c 
on o.customer_id = c.customer_id 
WHERE o.total_amount > (select avg(total_amount) FROM Orders) 
group by customer_name order by avg(total_amount) desc;
-- or
SELECT DISTINCT c.customer_name
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.total_amount > (SELECT AVG(total_amount) FROM Orders);
select c.customer_name,total_amount from orders o join customers c 
on o.customer_id = c.customer_id WHERE o.total_amount > (
SELECT AVG(total_amount) FROM Orders) order by total_amount desc;

-- 10.Write a query to find the product with the highest sales in each category.
select p.category,total_amount,quantity 
from products p 
join orderdetails od 
join orders o on p.product_id = od.order_id =o.order_id 
order by quantity desc;

-- 11.Write a query to list all customers who have placed more than one order, 
-- including their customer names and the number of orders they have placed.
SELECT c.customer_name, COUNT(o.order_id) AS order_count
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name
HAVING COUNT(o.order_id) > 1;

-- 12.Write a query to display each customer and the products they have ordered, 
-- including the customer name, product name, and quantity ordered.
SELECT c.customer_name, p.product_name, od.quantity
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN orderdetails od ON o.order_id = od.order_id
JOIN products p ON od.product_id = p.product_id
ORDER BY c.customer_name, p.product_name;

-- 13.Write a query to calculate the total revenue generated for each product category, 
-- displaying the category name and total revenue.
SELECT p.category, SUM(od.quantity * od.price) AS total_revenue
FROM products p
JOIN orderdetails od ON p.product_id = od.product_id
GROUP BY p.category;

-- 14.Write a query to count how many orders were placed in each month of the current year, 
-- displaying the month and the number of orders.
select monthname(order_date),count(order_id) as orders 
from orders group by monthname(order_date);

-- 15.Write a query to list products that have been ordered fewer than 10 times,
-- displaying the product name and the total quantity ordered.
select product_name,sum(quantity) 
from orders o 
join orderdetails od join products p 
ON p.product_id = od.order_id = o.order_id 
group by product_name having sum(quantity) < 10 
order by sum(quantity) desc;

-- 16.Write a query to list customers who have placed more than 10 orders,
-- displaying the customer name and the total number of orders they’ve placed.
SELECT c.customer_name, COUNT(o.order_id) AS order_count
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name
HAVING order_count > 10
ORDER BY order_count DESC;

-- 17.Write a query to rank cities based on the total revenue generated from orders placed by customers residing in each city,
-- displaying the city name and total revenue.
select c.customer_city,sum(quantity * price) as tota_revenue,
rank() over(order by sum(quantity * price) desc) as revenue_rank 
from customers c 
join orders o on c.customer_id = o.order_id 
join orderdetails od on o.order_id = od.order_id 
group by customer_city;

-- 18.Write a query to find all orders where more than 3 different products were ordered,
-- displaying the order ID, order date, and customer name.
select o.order_id,c.customer_name,o.order_date,product_name 
from customers c 
join orders o on c.customer_id = o.customer_id  
join products p on o.order_id = p.product_id 
group by o.order_id,o.order_date,c.customer_name
having COUNT(distinct p.product_name) > 3;

-- 19.Write a query to display the most popular product (based on quantity ordered) in each region,
-- including the region name and product name.
select cr.region,p.product_name,sum(quantity) as total_quantity,
dense_rank() over(partition by cr.region order by sum(quantity) desc) as popularity_rank 
from cityregionmapping cr 
join customers c on c.customer_city = cr.customer_city 
join orders o on c.customer_id = o.customer_id
join orderdetails od on od.order_id = o.order_id 
join products p on od.product_id = p.product_id group by cr.region,p.product_name;
