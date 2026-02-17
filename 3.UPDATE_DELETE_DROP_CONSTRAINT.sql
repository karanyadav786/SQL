USE startersql;

											-- UPDATE : Modifying Existing Data 
											-- The UPDATE statement is used to change values in one or more rows.
                                            
UPDATE users
SET name = 'Alicia'
WHERE id = 1;

UPDATE users
SET name = 'Robert', email = 'robert@example.com', gender='Male'
WHERE id = 2;

UPDATE users
SET gender = 'Other'; -- Without WHERE: updates every row in the table.

UPDATE users
SET salary = salary + 10000
WHERE salary < 60000;  -- Increase salary by ₹10,000 for all users whose salary is less than ₹60,000.


                                   -- DELETE - Removing Data from a Table
DELETE FROM users
WHERE id = 3;  -- Delete One Row

DELETE FROM users
WHERE gender = 'Other'; -- Delete multiple rows

DELETE FROM users
ORDER BY created_at ASC
LIMIT 2; -- Deletes 2 oldest records only.

DELETE FROM users; -- Table becomes empty, but structure remains.

DROP TABLE users; -- This removes the table structure and all data permanently


	-- TRUNCATE : statement is used to remove all rows from a table instantly,but keep the table structure (columns, constraints, etc.)
    -- We cannot apply WHERE condition to the Truncate
TRUNCATE TABLE users; 


  -- CONSTRAINTS : Constraints  are rules applied to table columns to ensure the accuracy, validity, and integrity of the data.
  
-- Add UNIQUE using ALTER TABLE ( below 3 queries are same)
-- Both create a UNIQUE constraint , but the first gives you the option to name it.
ALTER TABLE users
ADD CONSTRAINT uni_email UNIQUE (email);

ALTER TABLE users
ADD UNIQUE (email);

ALTER TABLE users
MODIFY COLUMN email VARCHAR(50) UNIQUE;

-- Ensures that values in a column satisfy a specific condition ( below 3 queries works same) 
ALTER TABLE users
ADD CONSTRAINT CHECK (date_of_birth > '1900-01-01');  -- Adding a CHECK constraint (NOT MODIFYING)

ALTER TABLE users
ADD CONSTRAINT chk_dob CHECK (date_of_birth > '1900-01-01'); -- You are naming the constraint manually (chk_dob). It helps you identify the constraint later — for example, if you ever want to drop or modify it.

ALTER TABLE users
ADD CHECK (date_of_birth > '1900-01-01');

ALTER TABLE users
MODIFY COLUMN date_of_birth DATE CHECK(date_of_birth > '1900-01-01'); -- Re-defining the column


-- ADD PRIMARY KEY
ALTER TABLE users
ADD PRIMARY KEY (id);

-- Change an existing column to NOT NULL:
ALTER TABLE users
MODIFY COLUMN name VARCHAR(100) NOT NULL;

ALTER TABLE users
CHANGE name name VARCHAR(100) NOT NULL;  -- The first name is the old column name. The second name is the new column name

ALTER TABLE users
MODIFY name VARCHAR(100) NOT NULL,
ADD CHECK (LENGTH(name) > 0); --  Using multiple ALTER actions together

ALTER TABLE users
ALTER COLUMN name VARCHAR(100) SET NOT NULL; -- THIS WILL NOT WORK IN MYSQL PLATFORM 

-- Add DEFAULT using ALTER TABLE:
ALTER TABLE users
ALTER COLUMN name SET DEFAULT TRUE;





					-- SQL Functions : SQL functions help you analyze, transform, or summarize data in your tables.
                    
-- 1. Aggregate Functions: These return a single value from a set of rows.
      -- COUNT() : total number of users
      -- MIN() and MAX() : Get the minimum and maximum value for all the rows / in 1 full column
      -- SUM()
      -- AVG()
SELECT COUNT(*) FROM users;   -- column ka name COUNT(*) likh kar aayega until we don't give our name

SELECT COUNT(*) AS total_females FROM users 
WHERE gender = 'Female';  

SELECT MIN(salary), MAX(salary) FROM users;      
SELECT MIN(salary) AS min_salary, MAX(salary) AS max_salary FROM users;  -- column ka name humne decide kara hai

SELECT MIN(name), MAX(name) FROM users; -- give the min and max name according to alpabetically

SELECT SUM(salary) FROM users;
SELECT SUM(name) FROM users;   -- Gives 0 
SELECT SUM(created_at) FROM users; -- gives long long value

SELECT AVG(salary) FROM users;

SELECT gender, AVG(salary) FROM users; -- ERROR

SELECT gender, AVG(salary) FROM users
GROUP BY gender;   -- Average salary by gender      
      
 -- 2. String Functions
      -- LENGTH() : Length of user names
      -- LOWER() and UPPER() : Convert names to lowercase or uppercase
      -- CONCAT()

SELECT name, LENGTH(name) FROM users;
SELECT id, LENGTH(id) FROM users;
SELECT created_at ,LENGTH(created_at) FROM users;

SELECT name, LOWER(name)  FROM users;
SELECT name, UPPER(name)  FROM users;
SELECT  UPPER(salary)  FROM users;-- DO NOT GIVE ANY ERROR

SELECT * , CONCAT(name , '_' , date_of_birth) AS user_name FROM users;

SELECT * , (name + '_' + date_of_birth) AS user_name FROM users;   -- Add the values
SELECT * , id-salary  FROM users; -- SUBTRACTION 
SELECT * , id/salary  FROM users; -- DIVISION 

 -- 3. Date Functions
       -- NOW() : Current date and time
       -- YEAR(), MONTH(), DAY() : Extract parts of date_of_birth
       -- DATEDIFF() : Find number of days between today(CURRENT DATE) and birthdate
       -- TIMESTAMPDIFF() : Calculate age in years 
SELECT NOW();
SELECT *,NOW() FROM users;

SELECT date_of_birth, YEAR(date_of_birth), DAY(date_of_birth) FROM users;
SELECT date_of_birth, YEAR(email), DAY(date_of_birth) FROM users; -- GIVES NULL VALUE FOR EACH ROW

SELECT name, DATEDIFF(CURDATE(),date_of_birth) AS days_lived FROM users;
 
SELECT name, TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) AS age FROM users; -- YEAR is the unit, it can be MONTH,DAY,MINUTE,SECOND
      
  -- 4. Mathematical Functions
     -- ROUND(): Round the number to the nearest whole number.
                -- If the number after decimal is 5 or more → round up : ROUND(12.6) =13
                -- If it is less than 5 → round down  :  ROUND(12.4) = 12
                -- ROUND(12.567, 2) =13.57
     -- FLOOR() : Drop the decimal part and go to the lower whole number 
                -- FLOOR(12.9) =12
                -- FLOOR(12.1 =12
                -- FLOOR(-12.1) =-13
     -- CEIL() :Go to the next higher whole number, even if the decimal is small
                -- CEIL(12.1) =13
                --  CEIL(12.9) =13
                --  CEIL(-12.1) =12
	 -- ROUND(12.75) → ₹13 (normal rounding)
     -- FLOOR(12.75) → ₹12 (always down)
	--  CEIL(12.75) → ₹13 (always up)
    
    -- MOD() : Find even or odd user IDs

SELECT salary, ROUND(salary), FLOOR(salary) , CEIL(salary)  FROM users;

SELECT id, MOD(id, 2)  FROM users;
SELECT id, MOD(email, 2)  FROM users;  -- GIVES 0 not NULL
 
 

   -- 5. Conditional Functions
      -- IF  : IF(condition, value_if_true, value_if_false)
SELECT name, gender, IF(gender = 'female' , 'Yes', 'No') AS is_female FROM users;
SELECT * FROM users;




 





