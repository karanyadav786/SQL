													-- JOINS

-- Purpose: teach INNER, LEFT, RIGHT, FULL (workaround), CROSS, SELF, NATURAL,
--          JOIN ... USING, JOIN ... ON, multi-table joins, aggregate joins,
--          and practical tips (indexes, ambiguous columns, performance).
-- Notes:
-- - Use this script in MySQL 8+. MySQL does not have FULL OUTER JOIN natively;
--   we illustrate the standard workaround using LEFT JOIN + RIGHT JOIN UNION.


-- We create simple tables: users, addresses, orders, products, employees.
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS employees;

CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    email VARCHAR(100)
);

CREATE TABLE addresses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,        -- foreign key to users.id (may be NULL)
    city VARCHAR(50)
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,        -- foreign key to users.id
    product_id INT,
    qty INT
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    price DECIMAL(8,2)
);

-- Self-join example table: employees with manager_id referencing employees.id
CREATE TABLE employees (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    manager_id INT NULL
);

-- ---------------------------
-- 2) Insert sample data
-- ---------------------------
-- users: 3 existing users
INSERT INTO users (name, email) VALUES
('Aarav',  'aarav@example.com'),   -- id = 1
('Sneha',  'sneha@example.com'),   -- id = 2
('Raj',    'raj@example.com');     -- id = 3

-- addresses: one address for user 1 and 2, and one address with user_id = 4 (invalid if FK enforced)
INSERT INTO addresses (user_id, city) VALUES
(1, 'Mumbai'),   -- matches user 1
(2, 'Kolkata'),  -- matches user 2
(NULL, 'Chennai'); -- address with no user (NULL) to illustrate unmatched child record

-- products
INSERT INTO products (name, price) VALUES
('Book', 199.00),  -- id = 1
('Pen',  20.00),   -- id = 2
('Phone',8999.00); -- id = 3

-- orders
INSERT INTO orders (user_id, product_id, qty) VALUES
(1, 1, 2),   -- Aarav ordered 2 Books
(2, 2, 5),   -- Sneha ordered 5 Pens
(4, 3, 1);   --  user_id = 4 doesn't exist in users

-- employees (self-join): Raj manages Sneha; Aarav has no manager
INSERT INTO employees (name, manager_id) VALUES
('Aarav', NULL),   -- id = 1
('Sneha', 3),      -- id = 2 (manager_id = 3 -> Raj)
('Raj', NULL);     -- id = 3


-- ---------------------------
-- 3) INNER JOIN
-- ---------------------------
-- INNER JOIN returns only rows where the join condition matches in BOTH tables.
-- - This returns rows only for user_id that exist in both users and orders.
SELECT users.id , users.name, orders.id ,orders.user_id, orders.product_id
FROM users INNER JOIN orders
ON users.id=orders.user_id;

-- ---------------------------
-- 4) LEFT JOIN (LEFT OUTER JOIN)
-- ---------------------------
-- Definition: LEFT JOIN returns all rows from the LEFT table and matching rows from the RIGHT table;
--             when no match exists, RIGHT columns are NULL.
-- Example: list all users and their orders (if any).
SELECT users.id, users.name,users.email,orders.product_id
FROM users LEFT JOIN orders
ON users.id=orders.user_id;

-- ---------------------------
-- 5) RIGHT JOIN (RIGHT OUTER JOIN)
-- ---------------------------
-- Definition: RIGHT JOIN returns all rows from the RIGHT table and matching rows from the LEFT;
--             when no match exists, LEFT columns are NULL.
-- Example: show all orders and matching user (if any). This is similar to LEFT JOIN with order of tables reversed.

SELECT *
FROM users RIGHT JOIN orders
ON users.id=orders.user_id;

-- ---------------------------
-- 6) FULL  JOIN (MySQL workaround)
-- ---------------------------
-- Definition: FULL JOIN returns all rows and where rows are not matching it fills gaps with NULLs.
-- MySQL does NOT have FULL JOIN; workaround uses UNION of LEFT and RIGHT excluding overlap.

SELECT *
FROM users LEFT JOIN orders  
ON users.id = orders.user_id

UNION

SELECT *
FROM users RIGHT JOIN orders  
ON users.id = orders.user_id;

-- Explanation:
-- - UNION removes duplicate overlapping rows 
-- - The result includes users without orders and orders without users 


-- ---------------------------
-- 7) CROSS JOIN (Cartesian product)
-- ---------------------------
-- Definition: CROSS JOIN returns the Cartesian product: every row of left combined with every row of right.
-- Example: all possible user-product combinations (useful for price lists or testing).

SELECT * 
FROM users CROSS JOIN products; -- NO SAME KIND OF COLUMN NEEDED TO JOIN THE CONDITION

-- Warning : CROSS JOIN can produce very large result sets (rows_left * rows_right).


-- ---------------------------
-- 8) SELF JOIN
-- ---------------------------
-- Definition: Self-join is joining a table to itself
-- This is useful when rows in the same table are related to each other.
-- For example, when users refer other users, and we store the ID of the person who referred them in the same users table. 
-- Example: show employee and their manager name.

SELECT e.id AS emp_id, e.name AS employee_name, m.id AS manager_id, m.name AS manager_name
FROM employees e INNER JOIN employees m
ON   e.id = m.manager_id;

-- Explanation:
-- - e is alias for employee row, m is alias for its manager row.
-- - Employees without managers will show manager = NULL.


-- ---------------------------
-- 9) NATURAL JOIN 
-- ---------------------------
-- NATURAL JOIN automatically joins on columns with the same names in both tables -> use carefully.
-- BY default it acts like INNER JOIN

SELECT * 
FROM addresses NATURAL JOIN orders; -- check condition on the same column name in both tables

SELECT * 
FROM addresses NATURAL JOIN orders
USING (id);   -- GIVES ERROR :  NATURAL JOIN already automatically joins based on all columns with the same name


-- USING 
-- USING lets you specify common column name
SELECT * 
FROM addresses JOIN orders
USING (id);




-- ---------------------------
-- 10) JOIN with multiple tables
-- ---------------------------
-- Example: show  name + city + product ordered (join users -> orders -> products -> addresses)
SELECT users.name , addresses.city, orders.qty , products.name 
FROM users  LEFT JOIN addresses  ON users.id = addresses.user_id
			LEFT JOIN orders  ON users.id = orders.user_id
			LEFT JOIN products  ON orders.product_id = products.id;


-- Explanation:
-- - Join order matters conceptually but optimizer can reorder; keep logical ON clauses clear.
-- - LEFT JOINs keep users even with missing addresses or orders.


-- ---------------------------
-- 11) JOIN + Aggregate (GROUP BY)
-- ---------------------------
-- Example: total quantity ordered per user (include users with zero orders using LEFT JOIN)
SELECT u.id AS user_id, u.name,
       COALESCE(SUM(o.qty), 0) AS total_qty
FROM users u
LEFT JOIN orders o ON u.id = o.user_id
GROUP BY u.id, u.name
ORDER BY u.id;

-- Explanation:
-- - COALESCE converts NULL to 0 for users without orders.
-- - GROUP BY must include non-aggregated columns (standard SQL rule).


-- ---------------------------
-- 12) JOIN vs. Subquery (brief)
-- ---------------------------
-- Example: find users who ordered product id = 1 using JOIN
SELECT DISTINCT u.id, u.name
FROM users u
JOIN orders o ON u.id = o.user_id
WHERE o.product_id = 1;

-- Same with subquery:
SELECT id, name FROM users
WHERE id IN (SELECT user_id FROM orders WHERE product_id = 1);

-- Note: JOIN often faster for retrieving columns from both tables; subqueries can be clearer for existence tests.




-- ---------------------------
-- 14) USING vs ON differences
-- ---------------------------
-- USING (column) is shorthand for ON left.column = right.column and returns only one copy of the column.
-- ON gives full flexibility (expressions, different column names).


-- ---------------------------
-- 16) INDEXES and PERFORMANCE tips
-- ---------------------------
-- Important: join columns should be indexed for performance. Example:
CREATE INDEX idx_orders_user_id ON orders(user_id);
CREATE INDEX idx_addresses_user_id ON addresses(user_id);
CREATE INDEX idx_orders_product_id ON orders(product_id);

-- Why? When you join users.id = orders.user_id, the DB can quickly find matching rows using the index.
-- Without indexes, joins may do full table scans and be slow on big tables.


-- ---------------------------
-- 17) Examples showing difference between INNER and LEFT
-- ---------------------------

-- INNER: only matching user-orders
SELECT u.id, u.name, o.id AS order_id
FROM users u
INNER JOIN orders o ON u.id = o.user_id;

-- LEFT: all users (including those without orders)
SELECT u.id, u.name, o.id AS order_id
FROM users u
LEFT JOIN orders o ON u.id = o.user_id;


-- ---------------------------
-- 18) DELETE with JOIN (delete child rows)
-- ---------------------------
-- Example: delete addresses of a given user using join (common pattern)
DELETE a
FROM addresses a
JOIN users u ON a.user_id = u.id
WHERE u.id = 2;

-- Explanation: this deletes addresses belonging to user id = 2.


-- ---------------------------
-- 19) UPDATE with JOIN (update based on another table)
-- ---------------------------
-- Example: increase price of products ordered by user id = 1 (demo only)
UPDATE products p
JOIN orders o ON p.id = o.product_id
SET p.price = p.price * 1.05
WHERE o.user_id = 1;


-- ---------------------------
-- 20) Practical pitfalls & rules summary (comments)
-- ---------------------------
-- * Always qualify column names when joining columns with the same name.
-- * Use LEFT JOIN when you want rows from the left table regardless of matches.
-- * Use INNER JOIN when you only want matching pairs.
-- * RIGHT JOIN is symmetric to LEFT JOIN; choose the form that makes the query readable.
-- * FULL OUTER JOIN is not in MySQL — use LEFT UNION RIGHT workaround.
-- * NATURAL JOIN can be dangerous; prefer explicit ON/USING.
-- * Index join columns for large tables for performance.
-- * Be careful with CROSS JOIN — it multiplies rows.
-- * When grouping/aggregating, apply aggregate functions and GROUP BY correctly.
-- * Test your joins with small datasets to confirm behavior before running on production data.

-- ---------------------------
-- 21) Cleanup indexes created for demo (optional)
-- ---------------------------
DROP INDEX IF EXISTS idx_orders_user_id ON orders;
DROP INDEX IF EXISTS idx_addresses_user_id ON addresses;
DROP INDEX IF EXISTS idx_orders_product_id ON orders;

-- End of JOINs explainer script
-- You can keep these comments in your SQL file; they do not affect execution.
