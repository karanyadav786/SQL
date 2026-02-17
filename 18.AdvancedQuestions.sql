-- find the second highest salary : https://leetcode.com/problems/second-highest-salary/
SELECT MAX(SALARY) as SecondHighestSalary FROM Employee
WHERE salary NOT IN (SELECT Max(salary) FROM Employee);


SELECT DISTINCT salary AS SecondHighestSalary
FROM Employee
ORDER BY salary DESC
LIMIT 1,1; -- but not work for NULL


SELECT salary
FROM (
  SELECT DISTINCT salary, DENSE_RANK() OVER (ORDER BY salary DESC) AS rnk
  FROM Employee
) t                    -- t is alias for the derived table
WHERE rnk = 2;




-- Department Highest Salary : https://leetcode.com/problems/department-highest-salary/
SELECT departmentId, MAX(salary)
FROM Employee
GROUP BY departmentId;


SELECT d.name AS Department,
       e.name AS Employee,
       e.salary AS Salary
FROM (
    SELECT *,
           DENSE_RANK() OVER (PARTITION BY departmentId ORDER BY salary DESC) AS rnk
    FROM Employee
) e
JOIN Department d
ON e.departmentId = d.id
WHERE e.rnk = 1;



-- Display alternate records  
SELECT *
FROM (
    SELECT name, age, salary, ROW_NUMBER() OVER (ORDER BY name) AS rn
    FROM person
) p
WHERE MOD(rn, 2) = 0;


-- Find duplicate emails : https://leetcode.com/problems/find-duplicate-emails/
SELECT email
FROM Person
GROUP BY email
HAVING COUNT(*)>1;


-- Display 1st and last row 
SELECT * 
FROM (SELECT *,ROW_NUMBER() OVER () AS rn FROM Employee) t 
WHERE rn=1 OR rn=(SELECT COUNT(*) FROM Employee);



-- Display last 2 rows
SELECT * 
FROM (SELECT *,ROW_NUMBER() OVER () AS rn FROM Employee) t 
ORDER BY rn DESC
LIMIT 2;

select * 
FROM (SELECT *,ROW_NUMBER() OVER() as rn FROM Employee) t 
WHERE rn > (SELECT COUNT(*)-2 FROM Employee);



-- Display first half records
select * 
FROM (SELECT *,ROW_NUMBER() OVER() as rn FROM Employee) t  
WHERE rn <= (SELECT COUNT(*)/2 FROM Employee);




-- Display second half records
select * 
FROM (SELECT *,ROW_NUMBER() OVER() as rn FROM Employee) t  
WHERE rn > (SELECT COUNT(*)/2 FROM Employee);


-- Find the nth highest salary : https://leetcode.com/problems/nth-highest-salary/
SELECT salary
FROM (
    SELECT DISTINCT salary, DENSE_RANK() OVER (ORDER BY salary DESC) AS rn
    FROM Employee
) t
WHERE rn = 1;


SELECT height,rn
FROM (
    SELECT DISTINCT height, ROW_NUMBER() OVER (ORDER BY height DESC) AS rn
    FROM Employee
); -- WRONG WAY : DISTINCT is applied to the entire row (height, rn), not just to height.
-- And ROW_NUMBER() always generates a unique number for every row — so no two rows are ever identical.
