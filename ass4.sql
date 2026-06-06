create database fahim4;

use fahim4;

-- Teacher টেবিল তৈরি
CREATE TABLE Teacher (
    TID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Dept VARCHAR(50),
    Age INT,
    Salary DECIMAL(10,2)
);

-- Department টেবিল তৈরি
CREATE TABLE Department (
    deptID INT PRIMARY KEY,
    deptName VARCHAR(50),
    location VARCHAR(100)
);

-- Teacher টেবিলে ডাটা ইনসার্ট
INSERT INTO Teacher (TID, FirstName, LastName, Dept, Age, Salary) VALUES
(1, 'Mizanur', 'Rahman', 'CSE', 28, 35000),
(2, 'Delwar', 'Hossain', 'CSE', 26, 33000),
(3, 'Shafiul', 'Islam', 'EEE', 24, 30000),
(4, 'Faisal', 'Imran', 'CSE', 30, 50000),
(5, 'Ahsan', 'Habib', 'English', 28, 28000);

-- Department টেবিলে ডাটা ইনসার্ট
INSERT INTO Department (deptID, deptName, location) VALUES
(1, 'CSE', 'Talaimari'),
(2, 'EEE', 'Talaimari'),
(3, 'English', 'Kazla'),
(4, 'BBA', 'Talaimari');

-- টেবিলের সব তথ্য প্রদর্শন করা: 
SELECT * FROM Teacher;

SELECT * FROM Department;

-- 1. Update the Salary of Teacher by 15% whose DeptName is ‘CSE’, otherwise update by 10% Salary.
UPDATE Teacher 
SET Salary = CASE 
    WHEN Dept = 'CSE' THEN Salary * 1.15 
    ELSE Salary * 1.10 
END;

-- 2. Write a query to insert/copy the values of all attributes from one table to another using (ID in) subquery.
IF OBJECT_ID('TeacherClone', 'U') IS NOT NULL DROP TABLE TeacherClone;
SELECT * INTO TeacherClone 
FROM Teacher 
WHERE TID IN (SELECT TID FROM Teacher);

-- 3. Write a query to find firstname and lastname as fullname, age whose salary is maximum.
SELECT CONCAT(FirstName, ' ', LastName) AS FullName, Age 
FROM Teacher 
WHERE Salary = (SELECT MAX(Salary) FROM Teacher);

-- 4. Write a query to find firstname, age, dept whose age is between 23 to 27.
SELECT FirstName, Age, Dept 
FROM Teacher 
WHERE Age BETWEEN 23 AND 27;

-- 5. Write a query to find TID, firstname whose salary is less than average salary.
SELECT TID, FirstName 
FROM Teacher 
WHERE Salary < (SELECT AVG(Salary) FROM Teacher);

-- 6. Write a query to update Dept by ‘English’ where Dept is ‘EEE’ using subquery.
UPDATE Teacher 
SET Dept = 'English' 
WHERE TID IN (SELECT TID FROM Teacher WHERE Dept = 'EEE');

-- 7. Write a query to update salary by multiplying the salary by 100 where salary is greater than 5000 using subquery.
UPDATE Teacher 
SET Salary = Salary * 100 
WHERE TID IN (SELECT TID FROM Teacher WHERE Salary > 5000);

-- 8. Write a query to find the name that starts with ‘k/s’ using a subquery.
SELECT FirstName, LastName 
FROM Teacher 
WHERE TID IN (SELECT TID FROM Teacher WHERE FirstName LIKE 'K%' OR FirstName LIKE 'S%');

-- 9. Find the Firstname, salary for all the teachers of CSE who have a higher salary than Delwar Hossain using subquery.
SELECT FirstName, Salary 
FROM Teacher 
WHERE Dept = 'CSE' AND Salary > (
    SELECT Salary FROM Teacher WHERE FirstName = 'Delwar' AND LastName = 'Hossain'
);

-- 10. Find out the id, names of all teachers who belong to the same department as the teacher ‘Mizanur’.
SELECT TID, FirstName, LastName 
FROM Teacher 
WHERE Dept = (SELECT Dept FROM Teacher WHERE FirstName = 'Mizanur');

-- 11. Find TID, salary, deptID whose salary is greater than average salary.
SELECT t.TID, t.Salary, d.deptID 
FROM Teacher t
INNER JOIN Department d ON t.Dept = d.deptName
WHERE t.Salary > (SELECT AVG(Salary) FROM Teacher);

-- 12. Find min salary from Teacher for each department where min salary is less than average salary.
SELECT Dept, MIN(Salary) AS MinSalary 
FROM Teacher 
GROUP BY Dept 
HAVING MIN(Salary) < (SELECT AVG(Salary) FROM Teacher);

-- 13. Find firstname, lastname, Dept where location name is kajla using subquery.
SELECT FirstName, LastName, Dept 
FROM Teacher 
WHERE Dept IN (SELECT deptName FROM Department WHERE location = 'Kazla');

-- 14. Write a query to find the TID, firstname, salary where the length of the firstname is at least 6.
SELECT TID, FirstName, Salary 
FROM Teacher 
WHERE LEN(FirstName) >= 6;
