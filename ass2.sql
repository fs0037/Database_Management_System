create database fahim2;

use fahim2;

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


/* টেবিলের সব তথ্য প্রদর্শন করা: */

SELECT * FROM Worker;

-- ১. FIRST_NAME-এর প্রথম ৩টি অক্ষর প্রিন্ট করা
SELECT LEFT(FIRST_NAME, 3) AS First_Three_Chars FROM Worker;

-- ২. ২০১৪ সালের ফেব্রুয়ারি থেকে মার্চের মধ্যে জয়েন করা কর্মীদের ডিটেইলস
SELECT * FROM Worker 
WHERE JOINING_DATE >= '2014-02-01' AND JOINING_DATE < '2014-04-01';

-- ৩. যারা কমপক্ষে ৬ মাস কাজ করেছে তাদের ডিটেইলস
SELECT * FROM Worker 
WHERE DATEDIFF(MONTH, JOINING_DATE, GETDATE()) >= 6;

-- ৪. যাদের টাইটেল 'Manager' তাদের স্যালারি আপডেট করা
UPDATE Worker 
SET SALARY = SALARY + 10000 -- (এখানে উদাহরণ হিসেবে স্যালারি 10000 বাড়ানো হয়েছে)
WHERE TITLE = 'Manager';

-- ৫. Admin ডিপার্টমেন্টের বোনাস আপডেট করা (শর্তসাপেক্ষে)
UPDATE Worker 
SET BONUS = CASE 
    WHEN JOINING_DATE < '2014-04-11 09:00:00' THEN SALARY * 0.10 
    ELSE SALARY * 0.05 
END
WHERE DEPARTMENT = 'Admin';

-- ৬. যারা কোনো বোনাস নেয়নি তাদের রেকর্ড ডিলিট করা
DELETE FROM Worker 
WHERE BONUS IS NULL OR BONUS = 0;

-- ৭. "Rana" এবং "Sajib" নামের কর্মীদের ডিটেইলস প্রিন্ট করা
SELECT * FROM Worker 
WHERE FIRST_NAME IN ('Rana', 'Sajib');

-- ৮. "Rana" এবং "Sajib" বাদে বাকি সবার ডিটেইলস প্রিন্ট করা
SELECT * FROM Worker 
WHERE FIRST_NAME NOT IN ('Rana', 'Sajib');

-- ৯. যাদের FIRST_NAME-এ 'a' অক্ষরটি আছে
SELECT * FROM Worker 
WHERE FIRST_NAME LIKE '%a%';

-- ১০. যাদের FIRST_NAME 'k' দিয়ে শুরু
SELECT * FROM Worker 
WHERE FIRST_NAME LIKE 'k%';

-- ১১. যাদের FIRST_NAME ৭ অক্ষরের এবং 'r' দিয়ে শেষ
SELECT * FROM Worker 
WHERE LEN(FIRST_NAME) = 7 AND FIRST_NAME LIKE '%r';

-- ১২. 'Sanjoy' নামের মধ্যে 'n' অক্ষরটি কত নম্বর পজিশনে আছে
SELECT CHARINDEX('n', FIRST_NAME) AS Position_of_n 
FROM Worker 
WHERE FIRST_NAME = 'Sanjoy';

-- ১৩. প্রতিটি ডিপার্টমেন্টের কর্মীদের গড় (Average) স্যালারি
SELECT DEPARTMENT, AVG(SALARY) AS Average_Salary 
FROM Worker 
GROUP BY DEPARTMENT;

-- ১৪. প্রতিটি ডিপার্টমেন্টে সর্বোচ্চ ও সর্বনিম্ন স্যালারি পাওয়া কর্মীদের লিস্ট
SELECT w.* FROM Worker w
INNER JOIN (
    SELECT DEPARTMENT, MAX(SALARY) AS MaxSal, MIN(SALARY) AS MinSal
    FROM Worker
    GROUP BY DEPARTMENT
) d ON w.DEPARTMENT = d.DEPARTMENT AND (w.SALARY = d.MaxSal OR w.SALARY = d.MinSal);

-- ১৫. 'Rana' নামের মধ্যে 'r' অক্ষরটি কত নম্বর পজিশনে আছে
SELECT CHARINDEX('r', FIRST_NAME) AS Position_of_r 
FROM Worker 
WHERE FIRST_NAME = 'Rana';

-- ১৬. FIRST_NAME-এর ডানদিকের ফাঁকা জায়গা (White spaces) মুছে প্রিন্ট করা
SELECT RTRIM(FIRST_NAME) AS Trimmed_Name FROM Worker;

-- ১৭. FIRST_NAME-এর ইউনিক (Unique) নামগুলো এবং তাদের দৈর্ঘ্য (Length)
SELECT DISTINCT FIRST_NAME, LEN(FIRST_NAME) AS Name_Length 
FROM Worker;

-- ১৮. FIRST_NAME-এর সব ছোট হাতের 'a' কে বড় হাতের 'A' দিয়ে রিপ্লেস করা
SELECT REPLACE(FIRST_NAME, 'a', 'A') AS Replaced_Name 
FROM Worker;


