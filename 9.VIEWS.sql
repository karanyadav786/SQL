																	-- VIEWS
                                                                    
-- A view in MySQL is a virtual table based on the result of a SELECT query. It does not store data itself — it always reflects the current data in the base tables.

-- Views are useful when:
-- You want to reuse logic
-- You want to hide certain columns from users
-- You want a "live snapshot" of filtered data i.e when u changed something in base table it will reflect in view table 

-- Creating a View: Suppose we want a view that lists all users earning more than ₹70,000.
CREATE VIEW high_salary_users AS
SELECT id, name, salary
FROM user
WHERE salary > 70000;

-- Querying the View
SELECT * FROM high_salary_users;


-- Demonstrating That a View is Always Up-To-Date
-- Step 1: View before update
SELECT * FROM high_salary_users;

-- Step 2: Update a user's salary
UPDATE user
SET salary = 72000
WHERE name = 'Raj';

-- Step 3: Query the view again
SELECT * FROM high_salary_users;
-- Notice how Raj is now included in the view — without updating the view itself. That’s because views always reflect live data from the original table.

-- Dropping a View
DROP VIEW high_salary_users;

-- Summary
-- Views act like saved SELECT queries
-- Views are not duplicated data bcs Changes to base tables are reflected automatically

