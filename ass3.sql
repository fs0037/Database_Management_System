create database fahim3;

use fahim3;

/* টেবিল তৈরি */

CREATE TABLE Worker (
    WORKER_ID INT PRIMARY KEY,
    FIRST_NAME VARCHAR(50),
    LAST_NAME VARCHAR(50),
    SALARY DECIMAL(10,2),
    JOINING_DATE DATETIME,
    DEPARTMENT VARCHAR(100),
    TITLE VARCHAR(50),
    BONUS DECIMAL(10,2)
);

CREATE TABLE Bonus (
    WORKER_REF_ID INT,
    BONUS_DATE DATETIME,
    BONUS_AMOUNT INT
);

CREATE TABLE Title (
    WORKER_REF_ID INT,
    WORKER_TITLE VARCHAR(50),
    AFFECTED_FROM DATETIME
);


/* ডাটা টেবিলে ঢোকানোর কোড */

INSERT INTO Worker (WORKER_ID, FIRST_NAME, LAST_NAME, SALARY, JOINING_DATE, DEPARTMENT, TITLE, BONUS) 
VALUES 
(1, 'Rana', 'Hamid', 100000, '2014-02-20 09:00:00', 'HR', 'Manager', 0),
(2, 'Sanjoy', 'Saha', 80000, '2014-06-11 09:00:00', 'Admin', 'Executive', 5000),
(3, 'Mahmudul', 'Hasan', 300000, '2014-02-20 09:00:00', 'HR', 'Manager', 10000),
(4, 'Asad', 'Zaman', 500000, '2014-02-20 09:00:00', 'Admin', 'Director', 0),
(5, 'Sajib', 'Mia', 500000, '2014-06-11 09:00:00', 'Admin', 'Director', 15000),
(6, 'Alamgir', 'Kabir', 200000, '2014-06-11 09:00:00', 'Account', 'Manager', 8000),
(7, 'Foridul', 'Islam', 75000, '2014-01-20 09:00:00', 'Account', 'Executive', 0),
(8, 'Keshob', 'Ray', 90000, '2014-04-11 09:00:00', 'Admin', 'Executive', 4000);


INSERT INTO Bonus (WORKER_REF_ID, BONUS_DATE, BONUS_AMOUNT) VALUES 
(1, '2019-02-20', 5000),
(2, '2019-06-11', 3000),
(3, '2019-02-20', 4000),
(4, '2019-02-20', 4500),
(5, '2019-06-11', 3500),
(6, '2019-06-12', NULL);


INSERT INTO Title (WORKER_REF_ID, WORKER_TITLE, AFFECTED_FROM) VALUES 
(1, 'Manager', '2019-02-20'),
(2, 'Executive', '2019-06-11'),
(8, 'Executive', '2019-06-11'),
(5, 'Manager', '2019-06-11'),
(4, 'Asst. Manager', '2019-06-11'),
(7, 'Executive', '2019-06-11'),
(6, 'Lead', '2019-06-11'),
(3, 'Lead', '2019-06-11');


/* টেবিলের সব তথ্য প্রদর্শন করা: */

SELECT * FROM Worker;

SELECT * FROM Bonus;

SELECT * FROM Title;


-- 1. List all the employees except ‘Manager’ & ‘Asst. Manager’.
SELECT w.* FROM Worker w
INNER JOIN Title t ON w.WORKER_ID = t.WORKER_REF_ID
WHERE t.WORKER_TITLE NOT IN ('Manager', 'Asst. Manager');

-- 2. List the workers in the ascending order of Designations of those joined after April 2014.
SELECT w.FIRST_NAME, w.LAST_NAME, t.WORKER_TITLE, w.JOINING_DATE
FROM Worker w
INNER JOIN Title t ON w.WORKER_ID = t.WORKER_REF_ID
WHERE w.JOINING_DATE > '2014-04-30'
ORDER BY t.WORKER_TITLE ASC;

-- 3. Write an SQL query to fetch the number of employees working in the department ‘Admin’.
SELECT COUNT(*) AS Admin_Employees_Count FROM Worker WHERE DEPARTMENT = 'Admin';

-- 4. Write an SQL query to fetch worker names with salaries >= 50000 and <= 100000.
SELECT CONCAT(FIRST_NAME, ' ', LAST_NAME) AS Full_Name, SALARY
FROM Worker
WHERE SALARY BETWEEN 50000 AND 100000;

-- 5. Write an SQL query to fetch the no. of workers for each department in the descending order.
SELECT DEPARTMENT, COUNT(WORKER_ID) AS Number_Of_Workers
FROM Worker
GROUP BY DEPARTMENT
ORDER BY Number_Of_Workers DESC;

-- 6. Write an SQL query to print details of the Workers who are also Managers.
SELECT w.* FROM Worker w
INNER JOIN Title t ON w.WORKER_ID = t.WORKER_REF_ID
WHERE t.WORKER_TITLE = 'Manager';

-- 7. Write an SQL query to show only odd rows from a table.
SELECT * FROM (
    SELECT *, ROW_NUMBER() OVER(ORDER BY WORKER_ID) AS RowNumber FROM Worker
) AS TempTable WHERE RowNumber % 2 != 0;

-- 8. Write an SQL query to show only even rows from a table.
SELECT * FROM (
    SELECT *, ROW_NUMBER() OVER(ORDER BY WORKER_ID) AS RowNumber FROM Worker
) AS TempTable WHERE RowNumber % 2 = 0;

-- 9. Write an SQL query to clone a new table from another table.
IF OBJECT_ID('WorkerClone', 'U') IS NOT NULL DROP TABLE WorkerClone;
SELECT * INTO WorkerClone FROM Worker;

-- 10. Write an SQL query to show the current date and time.
SELECT GETDATE() AS Current_Date_Time;

-- 11. Write an SQL query to show the top n (say 10) records of a table with Name and Designation.
SELECT TOP 10 CONCAT(w.FIRST_NAME, ' ', w.LAST_NAME) AS Name, t.WORKER_TITLE AS Designation
FROM Worker w
INNER JOIN Title t ON w.WORKER_ID = t.WORKER_REF_ID;

-- 12. Write an SQL query to determine the nth (say n=5) highest salary from a table.
SELECT DISTINCT SALARY 
FROM Worker 
ORDER BY SALARY DESC 
OFFSET 4 ROWS FETCH NEXT 1 ROWS ONLY; 

-- 13. Write an SQL query to fetch the list of employees with the same salary.
SELECT w1.FIRST_NAME, w1.LAST_NAME, w1.SALARY
FROM Worker w1
INNER JOIN Worker w2 ON w1.SALARY = w2.SALARY AND w1.WORKER_ID != w2.WORKER_ID;

-- 14. Write an SQL query to show the second highest salary from a table.
SELECT MAX(SALARY) AS Second_Highest_Salary
FROM Worker
WHERE SALARY < (SELECT MAX(SALARY) FROM Worker);

-- 15. Write an SQL query to fetch the first 50% records from a table.
SELECT TOP 50 PERCENT * FROM Worker ORDER BY WORKER_ID ASC;

-- 16. Write an SQL query to fetch the departments that have less than five people in it.
SELECT DEPARTMENT, COUNT(WORKER_ID) AS People_Count
FROM Worker
GROUP BY DEPARTMENT
HAVING COUNT(WORKER_ID) < 5;

-- 17. Write an SQL query to show all departments along with the number of people in there.
SELECT DEPARTMENT, COUNT(WORKER_ID) AS Number_Of_People
FROM Worker
GROUP BY DEPARTMENT;

-- 18. Write an SQL query to show the last record from table.
SELECT TOP 1 * FROM Worker ORDER BY WORKER_ID DESC;

-- 19. Write an SQL query to fetch the first row of a table.
SELECT TOP 1 * FROM Worker ORDER BY WORKER_ID ASC;

-- 20. Write an SQL query to fetch the last five records from table.
SELECT * FROM (
    SELECT TOP 5 * FROM Worker ORDER BY WORKER_ID DESC
) AS LastFiveRecords
ORDER BY WORKER_ID ASC;

-- 21. Write an SQL query to print the name of employees having the highest salary in each department.
SELECT w.FIRST_NAME, w.LAST_NAME, w.DEPARTMENT, w.SALARY
FROM Worker w
INNER JOIN (
    SELECT DEPARTMENT, MAX(SALARY) AS MaxSalary
    FROM Worker GROUP BY DEPARTMENT
) ds ON w.DEPARTMENT = ds.DEPARTMENT AND w.SALARY = ds.MaxSalary;

-- 22. Write an SQL query to fetch three max salaries from table.
SELECT DISTINCT TOP 3 SALARY FROM Worker ORDER BY SALARY DESC;
