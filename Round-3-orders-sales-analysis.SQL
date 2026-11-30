USE classicmodels;

-- ROUND 3 Order & Sales Analysis

# 1
SELECT ordernumber, COUNT(orderLineNumber) AS total_order_item
FROM orderdetails GROUP BY ordernumber;


# 2
SELECT ROUND(AVG(total_items),1) AS avg_order_items FROM( 
SELECT ordernumber, Count(orderLineNumber) AS total_items
FROM orderdetails GROUP BY ordernumber) AS order_summary;


# 3
SELECT orderNumber, SUM(quantityOrdered * priceEach) 
AS total_Sales FROM orderdetails GROUP BY orderNumber
ORDER BY total_Sales DESC LIMIT 10;


# 4
SELECT ordernumber, SUM(quantityOrdered * priceEach) AS total_sales
FROM orderdetails GROUP BY ordernumber
HAVING total_sales > 5000;


# 5
SELECT ordernumber, SUM(quantityOrdered) AS total_qty
FROM orderdetails GROUP BY ordernumber;


# 6
SELECT ordernumber, ROUND(AVG(priceEach),2) AS avg_selling_price
FROM orderdetails GROUP BY ordernumber;

# 7
SELECT c.customernumber, count(o.ordernumber) AS number_of_orders,
YEAR(o.orderdate) AS Years FROM customers c 
JOIN orders o ON c.customernumber = o.customernumber
GROUP BY c.customernumber, Years;


# 8
SELECT MONTH(o.orderdate) AS months, 
SUM(od.quantityOrdered * od.priceEach) AS total_sales
FROM orders o JOIN orderdetails od ON 
o.ordernumber = od.ordernumber WHERE YEAR(o.orderdate) = 2004
GROUP BY MONTH(o.orderdate);


# 9 
SELECT c.customernumber, 
ROUND(SUM(od.quantityOrdered * od.priceEach) / COUNT(DISTINCT o.ordernumber),2) 
AS aov FROM customers c JOIN orders o ON 
c.customernumber = o.customernumber JOIN orderdetails od 
ON o.ordernumber = od.ordernumber GROUP BY c.customernumber
ORDER BY aov DESC LIMIT 10;


# 10
SELECT o.status, SUM(od.quantityOrdered) AS 
total_qty_sold, SUM(od.quantityOrdered * od.priceEach) 
AS total_sales FROM orders o JOIN orderdetails od
ON o.ordernumber = od.ordernumber GROUP BY o.status;








