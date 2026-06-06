create database fahim1;

use fahim1;

/* ১. Worker টেবিল তৈরি করা: */

CREATE TABLE Worker (
    WORKER_ID INT PRIMARY KEY,
    FIRST_NAME VARCHAR(50),
    LAST_NAME VARCHAR(50),
    SALARY INT,
    DEPT_NAME VARCHAR(50)
);

/* ২. JOINING_DATE নামে নতুন কলাম যোগ করা: */

ALTER TABLE Worker ADD JOINING_DATE DATETIME;

/* ৩. SALARY কলামের ডাটাটাইপ পরিবর্তন করা: */

ALTER TABLE Worker ALTER COLUMN SALARY DECIMAL(10,2);

/* ৪. DEPT_NAME কলামের নাম পরিবর্তন করে DEPARTMENT করা: */

EXEC sp_rename 'Worker.DEPT_NAME', 'DEPARTMENT', 'COLUMN';

/* ৫. DEPARTMENT ফিল্ডের কলাম উইডথ (Column Width) পরিবর্তন করা: */

ALTER TABLE Worker ALTER COLUMN DEPARTMENT VARCHAR(100);

/*LAB ASSIGNMENT 2:
১. WORKER_ID বাদে সব কলামে NULL মান অ্যালাউ (Allow) করা: */

ALTER TABLE Worker ALTER COLUMN FIRST_NAME VARCHAR(50) NULL;
ALTER TABLE Worker ALTER COLUMN LAST_NAME VARCHAR(50) NULL;
ALTER TABLE Worker ALTER COLUMN SALARY DECIMAL(10,2) NULL;
ALTER TABLE Worker ALTER COLUMN DEPARTMENT VARCHAR(100) NULL;
ALTER TABLE Worker ALTER COLUMN JOINING_DATE DATETIME NULL;

/* ২. SALARY > 100 চেক করার জন্য কনস্ট্রেইন্ট যোগ করা: */

ALTER TABLE Worker ADD CONSTRAINT CHK_Salary CHECK (SALARY > 100);

/* ৩. FIRST_NAME ফিল্ডকে UNIQUE হিসেবে ডিফাইন করা: */

ALTER TABLE Worker ADD CONSTRAINT UC_FirstName UNIQUE (FIRST_NAME);

/*  WORKER_ID কলামের জন্য প্রাইমারি কি (Primary Key) তৈরি করা: */

ALTER TABLE Worker ADD PRIMARY KEY (WORKER_ID);

/* LAB ASSIGNMENT 3:
১. টেবিলে কমপক্ষে ১০টি রো (row) ইনসার্ট করা: */

INSERT INTO Worker (WORKER_ID, FIRST_NAME, LAST_NAME, SALARY, DEPARTMENT, JOINING_DATE) VALUES
(1, 'Rana', 'Hamid', 100000, 'HR', '2014-02-20 09:00:00'),
(2, 'Sanjoy', 'Saha', 80000, 'Admin', '2014-06-11 09:00:00'),
(3, 'Mahmudul', 'Hasan', 300000, 'HR', '2014-02-20 09:00:00'),
(4, 'Asad', 'Zaman', 500000, 'Admin', '2014-02-20 09:00:00'),
(5, 'Sajib', 'Mia', 500000, 'Admin', '2014-06-11 09:00:00'),
(6, 'Alamgir', 'Kabir', 200000, 'Account', '2014-06-11 09:00:00'),
(7, 'Foridul', 'Islam', 75000, 'Account', '2014-01-20 09:00:00'),
(8, 'Keshob', 'Ray', 90000, 'Admin', '2014-04-11 09:00:00'),
(9, 'Rahim', 'Uddin', 120000, 'IT', '2014-05-15 09:00:00'),
(10, 'Karim', 'Boksh', 110000, 'IT', '2014-07-22 09:00:00');


/* ২. WORKER টেবিলের সব তথ্য প্রদর্শন করা: */

SELECT * FROM Worker;

/* ৩. প্রথম ৫ জন এমপ্লয়ির FIRST_NAME এবং LAST_NAME কে FULL_NAME হিসেবে প্রদর্শন করা: */

SELECT TOP 5 WORKER_ID,(FIRST_NAME + ' ' + LAST_NAME) AS FULL_NAME, SALARY, DEPARTMENT, JOINING_DATE
FROM Worker;

/* ৪. Admin ডিপার্টমেন্টে কাজ করা এমপ্লয়িদের সম্পূর্ণ রেকর্ড প্রদর্শন করা: */

SELECT * FROM Worker WHERE DEPARTMENT = 'Admin';

/* ৫. যাদের স্যালারি 10000 এর বেশি তাদের নাম বের করা: */

SELECT FIRST_NAME, LAST_NAME FROM Worker WHERE SALARY > 10000;

/* ৬. Sanjoy এর চেয়ে কার Salary বেশি তা বের করার কোড: */

SELECT * FROM Worker
WHERE SALARY > (SELECT SALARY FROM Worker WHERE FIRST_NAME = 'Sanjoy');

/* ৭. ৮ নম্বর ID ধারী Worker এর স্যালারি 95000-এ আপডেট করা: */

UPDATE Worker SET SALARY = 95000 WHERE WORKER_ID = 8;

/* ৮. যাঁর FIRST_NAME 'Asad' তার রেকর্ড ডিলিট করা: */

DELETE FROM Worker WHERE FIRST_NAME = 'Asad';

