create database fahim5;

use fahim5;

-- salesman টেবিল তৈরি
CREATE TABLE salesman (
    salesman_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50),
    commission DECIMAL(4,2)
);
GO

-- customer টেবিল তৈরি
CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    cust_name VARCHAR(50),
    city VARCHAR(50),
    grade INT NULL,
    salesman_id INT
);
GO

-- orders টেবিল তৈরি
CREATE TABLE orders (
    ord_no INT PRIMARY KEY,
    purch_amt DECIMAL(10,2),
    ord_date DATE,
    customer_id INT,
    salesman_id INT
);
GO

-- salesman টেবিলে ডাটা
INSERT INTO salesman (salesman_id, name, city, commission) VALUES
(5001, 'James Hoog', 'New York', 0.15),
(5002, 'Nail Knite', 'Paris', 0.13),
(5005, 'Pit Alex', 'London', 0.11),
(5006, 'Mc Lyon', 'Paris', 0.14),
(5003, 'Lauson Hen', 'Berlin', 0.12),
(5007, 'Paul Adam', 'Rome', 0.13);
GO

-- customer টেবিলে ডাটা
INSERT INTO customer (customer_id, cust_name, city, grade, salesman_id) VALUES
(3002, 'Nick Rimando', 'New York', 100, 5001),
(3005, 'Graham Zusi', 'California', 200, 5002),
(3001, 'Brad Guzan', 'London', 300, 5005),
(3004, 'Fabian Johns', 'Paris', 300, 5006),
(3007, 'Brad Davis', 'New York', 200, 5001),
(3009, 'Geoff Camero', 'Berlin', 100, 5003),
(3008, 'Julian Green', 'London', 300, 5002),
(3003, 'Jozy Altidor', 'Moscow', 200, 5007);
GO

-- orders টেবিলে ডাটা
INSERT INTO orders (ord_no, purch_amt, ord_date, customer_id, salesman_id) VALUES
(70001, 150.50, '2012-10-05', 3005, 5002),
(70009, 270.65, '2012-09-10', 3001, 5005),
(70002, 65.26, '2012-10-05', 3002, 5001),
(70004, 110.50, '2012-08-17', 3009, 5003),
(70007, 948.50, '2012-09-10', 3005, 5002),
(70005, 2400.60, '2012-07-27', 3007, 5001),
(70008, 5760.00, '2012-09-10', 3002, 5001),
(70010, 1983.43, '2012-10-10', 3004, 5006),
(70003, 2480.40, '2012-10-10', 3009, 5003),
(70012, 250.45, '2012-06-27', 3008, 5002),
(70011, 75.29, '2012-08-17', 3003, 5007),
(70013, 3045.60, '2012-04-25', 3002, 5001);
GO


-- 1. Write a query to create a view for those salesmen belongs to the city New York.
CREATE VIEW v_newyork_salesmen AS 
SELECT * FROM salesman WHERE city = 'New York';
GO

-- 2. Write a query to create a view for all salesmen with columns salesman_id, name and city.
CREATE VIEW v_salesmen_basic_info AS 
SELECT salesman_id, name, city FROM salesman;
GO

-- 3. Write a query to find the salesmen of the city New York who achieved the commission more than 13%.
CREATE VIEW v_ny_salesmen_high_comm AS 
SELECT * FROM salesman WHERE city = 'New York' AND commission > 0.13;
GO

-- 4. Write a query to create a view to getting a count of how many customers we have at each level of a grade.
CREATE VIEW v_grade_count AS 
SELECT grade, COUNT(*) AS count_customers FROM customer GROUP BY grade;
GO

-- 5. Write a query to create a view to keeping track the number of customers ordering, number of salesmen attached, average amount of orders and the total amount of orders in a day.
CREATE VIEW v_daily_order_stats AS 
SELECT ord_date, 
       COUNT(DISTINCT customer_id) AS num_customers, 
       COUNT(DISTINCT salesman_id) AS num_salesmen, 
       AVG(purch_amt) AS avg_amt, 
       SUM(purch_amt) AS total_amt 
FROM orders GROUP BY ord_date;
GO

-- 6. Write a query to create a view that shows for each order the salesman and customer by name.
CREATE VIEW v_order_names AS 
SELECT o.ord_no, s.name AS salesman_name, c.cust_name AS customer_name 
FROM orders o 
JOIN salesman s ON o.salesman_id = s.salesman_id 
JOIN customer c ON o.customer_id = c.customer_id;
GO

-- 7. Write a query to create a view that finds the salesman who has the customer with the highest order of a day.
CREATE VIEW v_highest_order_salesman_per_day AS 
SELECT o.ord_date, s.name AS salesman_name, o.purch_amt 
FROM orders o 
JOIN salesman s ON o.salesman_id = s.salesman_id 
WHERE o.purch_amt = (
    SELECT MAX(purch_amt) FROM orders o2 WHERE o2.ord_date = o.ord_date
);
GO

-- 8. Write a query to create a view that shows all of the customers who have the highest grade.
CREATE VIEW v_highest_grade_customers AS 
SELECT * FROM customer WHERE grade = (SELECT MAX(grade) FROM customer);
GO

-- 9. Write a query to create a view that shows the number of the salesman in each city.
CREATE VIEW v_city_salesmen_count AS 
SELECT city, COUNT(*) AS num_salesmen FROM salesman GROUP BY city;
GO

-- 10. Write a query to create a view that shows the average and total orders for each salesman after his or her name.
CREATE VIEW v_salesman_order_stats AS 
SELECT s.name, AVG(o.purch_amt) AS avg_order, SUM(o.purch_amt) AS total_order 
FROM salesman s 
JOIN orders o ON s.salesman_id = o.salesman_id 
GROUP BY s.name;
GO

-- 11. Write a query to create a view that shows each salesman with more than one customers.
CREATE VIEW v_multi_customer_salesmen AS 
SELECT s.name, COUNT(c.customer_id) AS customer_count 
FROM salesman s 
JOIN customer c ON s.salesman_id = c.salesman_id 
GROUP BY s.name 
HAVING COUNT(c.customer_id) > 1;
GO

-- 12. Write a query to create a view that shows all matches of customers with salesman such that at least one customer in the city of customer served by a salesman in the city of the salesman.
CREATE VIEW v_city_match_cust_salesman AS 
SELECT c.cust_name, c.city AS cust_city, s.name AS salesman_name, s.city AS salesman_city 
FROM customer c 
JOIN salesman s ON c.salesman_id = s.salesman_id 
WHERE c.city = s.city;
GO

-- 13. Write a query to create a view that shows the number of orders in each day.
CREATE VIEW v_daily_orders_count AS 
SELECT ord_date, COUNT(ord_no) AS num_orders FROM orders GROUP BY ord_date;
GO

-- 14. Write a query to create a view that finds the salesmen who issued orders on October 10th, 2012.
CREATE VIEW v_oct_10_salesmen AS 
SELECT DISTINCT s.* FROM salesman s 
JOIN orders o ON s.salesman_id = o.salesman_id 
WHERE o.ord_date = '2012-10-10';
GO

-- 15. Write a query to create a view that finds the salesmen who issued orders on either August 17th, 2012 or October 10th, 2012.
CREATE VIEW v_specific_date_salesmen AS 
SELECT DISTINCT s.* FROM salesman s 
JOIN orders o ON s.salesman_id = o.salesman_id 
WHERE o.ord_date IN ('2012-08-17', '2012-10-10');
GO

-- Show View
SELECT * FROM v_daily_order_stats;
