USE startersql;
SELECT * FROM users;

                                     -- Querying Data using SELECT
                                     -- Filtering Rows with WHERE
SELECT name,id  FROM users;

SELECT * FROM users
WHERE gender = 'Male';

SELECT * FROM users
WHERE gender IS 'Male';     -- ERROR ( IS in SQL is used only for comparing with NULL or boolean values)

SELECT * FROM users
WHERE gender !='Male';

SELECT * FROM users
WHERE gender <>'Male';

SELECT * FROM users 
WHERE date_of_birth < '1995-01-01';

SELECT * FROM users
WHERE id > 10;

SELECT * FROM users 
WHERE id >= 5;    

SELECT * FROM users 
WHERE date_of_birth = NULL;     -- WORK PROPERLY WITH =

SELECT * FROM users 
WHERE date_of_birth IS NULL;    -- IS in SQL is used only for comparing with NULL or boolean values

SELECT * FROM users 
WHERE date_of_birth IS NOT NULL;

SELECT * FROM users 
WHERE date_of_birth != NULL;

SELECT * FROM users 
WHERE date_of_birth BETWEEN '1990-01-01' AND '2000-12-31';   -- both 1990-01-01 and 2000-12-31 are included in the result.

SELECT * FROM users
WHERE date_of_birth >= '1990-01-01'
  AND date_of_birth <= '2000-12-31';

SELECT * FROM users 
WHERE gender IN ('Male', 'Other');    -- IN operator is used to check whether a value matches any value in a list of specified values.It’s a compact form of multiple OR conditions.

SELECT * FROM users
WHERE gender = 'Male' OR gender = 'Other';  -- This is not used because we have to write multiples conditions (gender = 'Male') . thta why we use IN

SELECT * FROM users
WHERE gender = 'Male' AND gender = 'Other';  -- NOT GIVES ERROR , BUT DONOT GIVE ANY ROWS

SELECT * FROM users
WHERE gender NOT IN ('Male', 'Female');   -- If you want rows that don’t match the list, use NOT IN 

-- The AND operator is used to combine two or more conditions, and returns TRUE only if all the conditions are true.
SELECT * FROM users 
WHERE gender = 'Female' AND date_of_birth > '1990-01-01';

SELECT * FROM users 
WHERE gender = 'Female' AND date_of_birth > '1990-01-01' AND salary <58000; -- APPLYING  MULTIPLE CONDITION IN : AND 

-- The OR operator is used to combine two or more conditions,and returns TRUE if any one of the conditions is true.
SELECT * FROM users
WHERE gender = 'Male' OR gender = 'Other';

-- LIKE (Pattern Matching) : The LIKE operator is used in a WHERE clause to search for a specific pattern in a text (string) column.
-- LIKE	Used for pattern matching in text columns
-- % : Any number of characters
-- _ : Exactly one character
SELECT * FROM users 
WHERE name LIKE 'A%';  -- Starts with A

SELECT * FROM users 
WHERE name LIKE '%A';  -- Ends with a (in SQL uppercase and lowercase is equal) 

SELECT * FROM users 
WHERE name LIKE '%li%'; -- Contains 'li'

SELECT * FROM users
WHERE name LIKE '_a%'; -- second character is a 

-- ORDER BY
SELECT * FROM users
ORDER BY date_of_birth ASC;

SELECT * FROM users 
ORDER BY name DESC;

SELECT * FROM users
ORDER BY gender ASC, name ASC; -- First sorts by gender (Female → Male → Other) If same gender, then sorts by name alphabetically.

SELECT * FROM users
ORDER BY 3 DESC;  -- Sorts by the 3rd column  in descending order.

-- LIMIT : The LIMIT clause is used to restrict the number of rows returned by a query.
SELECT * FROM users 
LIMIT 5;  -- Top 5 rows

SELECT * FROM users 
LIMIT 10 OFFSET 5;  -- Skip first 5 rows, then get next 10

SELECT * FROM users 
LIMIT 5, 10;  -- Get 10 rows starting from the 6th row (Same as above)

SELECT * FROM users 
ORDER BY created_at DESC
LIMIT 10;













