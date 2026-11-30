USE classicmodels;

# ROUND 5 [BUSINESS PERFORMANCE ANALYSIS]


# 1. Find the total sales and total patments received for each customers.

SELECT c.customernumber, 
	SUM(p.amount) AS total_payments FROM 
	customers c JOIN payments p ON c.customernumber = p.customernumber
GROUP BY c.customernumber;


# 2. Find the top 5 customers based on the number of orders placed.

SELECT c.customerNumber, COUNT(o.ordernumber) AS num_of_orders
FROM customers c JOIN orders o ON c.customerNumber = o.customernumber
GROUP BY c.customerNumber ORDER BY num_of_orders DESC LIMIT 5;


# 3. Find the average order value (AOV) for each country.

SELECT
   c.country, 
   ROUND(SUM(od.quantityOrdered * od.priceEach) /
   COUNT(o.ordernumber),2) AS AVG_order_vale FROM 
   customers c JOIN orders o ON c.customerNumber = o.customerNumber
   JOIN orderdetails od ON o.ordernumber = od.ordernumber
GROUP BY c.country;
   
   


# 4. Find the top 5 customers based  on total sales

SELECT c.customernumber, SUM(od.quantityOrdered * od.priceEach) AS 
total_sales FROM customers c JOIN  orders o ON 
c.customernumber = o.customernumber JOIN orderdetails od 
ON o.ordernumber = od.ordernumber GROUP BY c.customernumber 
ORDER BY total_sales DESC LIMIT 5;


# 5. Find the total quantity sold and sales value for each product line.

SELECT p.productline, SUM(quantityOrdered) AS quantity_sold,
SUM(od.quantityOrdered * od.priceEach) AS sales_value
FROM orderdetails od JOIN products p 
ON od.productcode = p.productcode GROUP BY p.productline;


# 6. Find products whose total sales value is greater than $100000.

SELECT p.productcode, p.productname, 
SUM(od.quantityOrdered * od.priceEach) AS total_sales
FROM products p JOIN orderdetails od 
ON p.productcode = od.productcode GROUP BY p.productcode, p.productname
HAVING total_sales > 100000;


# 7. Find the number of orders placed in each month.

SELECT YEAR(orderdate) AS year_order, MONTH(orderdate) AS Month_order, 
COUNT(ordernumber) AS number_of_orders FROM orders
GROUP BY YEAR(orderdate), MONTH(orderdate);


# 8. Find the percentage contribution of each product line to total sales.

SELECT p.productline, ROUND(SUM(od.quantityOrdered * od.priceEach) /
(SELECT SUM(quantityOrdered * priceEach) FROM orderdetails) 
* 100,2) AS sales_percentage FROM products p JOIN orderdetails od
ON p.productCode = od.productCode GROUP BY productline;

# 9. Find customers who have placed orders but have not made any payments.

SELECT DISTINCT customernumber FROM orders 
WHERE customernumber NOT IN (SELECT customernumber FROM payments);


# 10. Find the top 5 countries based on total payments recieved.

SELECT c.country, SUM(p.amount) AS 
total_payment_received FROM customers c 
JOIN payments p ON c.customernumber = p.customernumber
GROUP BY c.country ORDER BY total_payment_received DESC LIMIT 5;






