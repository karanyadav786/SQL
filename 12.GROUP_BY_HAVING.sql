											
                                              -- GROUP BY and HAVING 
-- The GROUP BY clause is used to group rows that have the same values in specified columns. 
-- It is typically used with aggregate functions like COUNT, SUM, AVG, MIN, or MAX.

-- The HAVING clause is used to filter groups after aggregation — similar to how WHERE filters individual rows.

SELECT gender, AVG(salary)
FROM user
GROUP BY gender;

SELECT id,gender, AVG(salary) -- GIVES ERROR : we cannot group id
FROM user
GROUP BY gender; 


SELECT referred_by_id, COUNT(*) AS total_referred
FROM user
WHERE referred_by_id IS NOT NULL
GROUP BY referred_by_id;


-- HAVING Clause: Filtering Groups
SELECT gender, AVG(salary) 
FROM user
GROUP BY gender
HAVING AVG(salary) > 64000;

SELECT gender, AVG(salary) 
FROM user
GROUP BY gender
WHERE AVG(salary) > 64000; -- GIVES ERROR : syntax error

-- Why not WHERE?
-- WHERE is used before grouping.
-- HAVING is used after groups are formed — it's the only way to filter aggregated values.


SELECT referred_by_id, COUNT(*) AS total_referred
FROM user
WHERE referred_by_id IS NOT NULL
GROUP BY referred_by_id
HAVING COUNT(*) > 3;



-- ROLLUP: To get subtotals and grand totals, you can use ROLLUP

SELECT gender, COUNT(*) AS total_users
FROM user
GROUP BY gender 
WITH ROLLUP;        -- just add only COUNT() FUNCTION LIKE

SELECT salary, COUNT(*) 
FROM user
WHERE salary >60000
GROUP BY salary
HAVING COUNT(*)>1
WITH ROLLUP;  -- WITH ROLLUP must come immediately after the GROUP BY clause, not at the end.
 
SELECT salary, COUNT(*) 
FROM user
WHERE salary >60000
GROUP BY salary
WITH ROLLUP
HAVING COUNT(*)>1;





