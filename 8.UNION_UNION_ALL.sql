CREATE TABLE admin_users (
id INT PRIMARY KEY,
 name VARCHAR(100),
 email VARCHAR(100),
 gender ENUM('Male', 'Female', 'Other'),
 date_of_birth DATE,
 salary INT
);

INSERT INTO admin_users (id, name, email, gender, date_of_birth, salary) VALUES
(101, 'Anil Kumar', 'anil@example.com', 'Male', '1985-04-12', 60000),
(102, 'Pooja Sharma', 'pooja@example.com', 'Female', '1992-09-20', 58000),
(103, 'Rakesh Yadav', 'rakesh@example.com', 'Male', '1989-11-05', 54000),
(104, 'Fatima Begum', 'fatima@example.com', 'Female', '1990-06-30', 62000);

                                                       --  UNION and UNION ALL
-- The UNION operator in SQL is used to combine the result sets of two or more SELECT statements. It removes duplicates by default.
-- If you want to include all rows including duplicates, use UNION ALL.
-- Rules of UNION
-- The number of columns and their data types must match in all SELECT statements.
-- UNION removes duplicates by default.
-- UNION ALL keeps duplicates.

SELECT id,name FROM user
UNION
SELECT id,name FROM admin_users;

SELECT * FROM user
UNION
SELECT * FROM admin_users;   -- GIVES ERROR : DIFFERENT NUMBER OF COLUMNS IN user and admin_users

SELECT name ,email FROM user
UNION
SELECT id,name FROM admin_users;  -- NO ERROR : BUT GIVES UNSTRUCTURED ROWS

-- UNION ALL  : If you want to keep duplicate names (if any), use UNION ALL.

SELECT name FROM user
UNION ALL
SELECT name FROM admin_users;

-- Adding separate roles : means dono tables ke rows ko ek particular values assign karna as a new column bana kar
SELECT name, 'User' AS role FROM user
UNION
SELECT name, 'Admin' AS role FROM admin_users;

/* ============================================================
   💡 BASIC DIFFERENCE BETWEEN FULL JOIN AND UNION
   ============================================================

   | FEATURE              | FULL JOIN                                           | UNION                                             |
   |-----------------------|----------------------------------------------------|---------------------------------------------------|
   | PURPOSE               | Combines rows from two tables based on a related   | Combines results of two SELECT queries            |
   |                       | column (horizontal merge)                          | (vertical merge / stacking results)               |
   |-----------------------|----------------------------------------------------|---------------------------------------------------|
   | MATCHING CONDITION    | Uses ON condition (e.g., ON users.id = orders.id)  | No ON condition required                          |
   |-----------------------|----------------------------------------------------|---------------------------------------------------|
   | OUTPUT TYPE           | Returns all rows from both tables,                 | Returns combined rows from both queries           |
   |                       | filling NULLs where there’s no match               | (must have same number and type of columns)       |
   |-----------------------|----------------------------------------------------|---------------------------------------------------|
   | DUPLICATES HANDLING   | Keeps all rows (including duplicates)              | Removes duplicates (use UNION ALL to keep them)   |
   |-----------------------|----------------------------------------------------|---------------------------------------------------|
   | SUPPORTED IN MYSQL    | ❌ Not directly (use LEFT JOIN + RIGHT JOIN + UNION)| ✅ Fully supported                                |
   |-----------------------|----------------------------------------------------|---------------------------------------------------|
   | SIMPLE MEANING        | Joins related data side-by-side                    | Combines query results one after another          |
   ------------------------------------------------------------ */



