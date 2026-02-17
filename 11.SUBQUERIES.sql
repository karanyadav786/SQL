                                                               -- Subqueries 
-- A subquery is a query nested inside another query. Subqueries are useful for breaking down complex problems into smaller parts.

-- They can be used in:
-- SELECT statements
-- WHERE clauses
-- FROM clauses

-- Example Scenario: Suppose we want to find all users who earn more than the average salary of all users.
-- Explanation:
-- The inner query: SELECT AVG(salary) FROM users returns the average salary.
-- The outer query : selects all users with a salary greater than that average.
SELECT id, name, salary FROM user
WHERE salary > (SELECT AVG(salary) FROM user);

SELECT id, name, salary FROM user
WHERE salary > AVG(salary) ;  -- ERROR : WRONG SYNTAX


-- Subquery with IN
-- Now let's say we want to find users who have been referred by someone who earns less than ₹75,000.

SELECT id, name, referred_by_id FROM user
WHERE referred_by_id IN (
    SELECT id FROM user WHERE salary < 75000
);

-- QUERY->SUBQUERY->SUBQUERY
SELECT id, name, referred_by_id FROM user
WHERE referred_by_id IN (
    SELECT id FROM user WHERE salary > (SELECT AVG(salary) FROM user)
); 


-- Explanation:
-- The inner query: returns a list of user IDs (referrers) who earn less than ₹75,000.
-- The outer query: selects users whose referred_by_id is in that list.


-- Inside SELECT columns (called scalar subqueries)
SELECT name, salary, (SELECT AVG(salary) FROM user) 
FROM user;



