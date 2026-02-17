--                                                              MORE ON MYSQL




/* ============================================================
   1️ LOGICAL OPERATORS
   ------------------------------------------------------------
   Logical operators combine multiple conditions in the WHERE clause.
   ------------------------------------------------------------

   Operator | Description                  | Example
   ------------------------------------------------------------
   AND       → All conditions must be true   salary > 50000 AND gender = 'Male'
   OR        → At least one is true          gender = 'Male' OR gender = 'Other'
   NOT       → Reverses a condition          NOT gender = 'Female'
*/

USE startersql;
SELECT * FROM user
WHERE salary > 50000 AND gender = 'Male';

SELECT * FROM user
WHERE gender = 'Male' OR gender = 'Other';

SELECT * FROM user
WHERE NOT gender = 'Female';


/* ============================================================
   3️ WILDCARD OPERATORS (used with LIKE)
   ------------------------------------------------------------
   Wildcards help in pattern matching for text.
   ------------------------------------------------------------

   Wildcard | Description         | Example
   ------------------------------------------------------------
   %         → Any sequence        WHERE name LIKE 'A%'  (starts with A)
   _         → One character       WHERE name LIKE '_a%' (second letter 'a')
*/

SELECT * FROM user 
WHERE name LIKE 'A%';

SELECT * FROM user 
WHERE name LIKE '_a_h%';



/* ============================================================
   4️ LIMIT WITH OFFSET
   ------------------------------------------------------------
   LIMIT restricts the number of rows returned.
   OFFSET skips a certain number of rows before returning results.
   ------------------------------------------------------------
*/

SELECT * FROM user
ORDER BY id
LIMIT 5 OFFSET 10;

-- Alternative syntax:
SELECT * FROM user
ORDER BY id
LIMIT 10, 5;




/* ============================================================
   5️ DISTINCT KEYWORD
   ------------------------------------------------------------
   DISTINCT returns only unique (non-duplicate) values.
   ------------------------------------------------------------
*/

SELECT DISTINCT created_at FROM user;




/* ============================================================
   6️⃣ TRUNCATE KEYWORD
   ------------------------------------------------------------
   TRUNCATE removes all rows from a table, but keeps the table structure 
   ------------------------------------------------------------
*/

TRUNCATE TABLE user;
/*
✅ Faster than DELETE FROM users;
❌ Cannot be rolled back (unless inside a transaction-safe environment).
*/



/* ============================================================
   7️⃣ CHANGE vs MODIFY COLUMN
   ------------------------------------------------------------
   Both are used to alter existing columns, but they differ slightly.
   ------------------------------------------------------------

   CHANGE → Rename column + Change datatype
   MODIFY → Only change datatype
*/

ALTER TABLE user
CHANGE COLUMN city location VARCHAR(150);

ALTER TABLE user
MODIFY COLUMN salary BIGINT;




