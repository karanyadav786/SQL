USE startersql;

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    sale_month VARCHAR(20),
    sale_amount INT
);
INSERT INTO sales (sale_id, emp_name, department, sale_month, sale_amount) VALUES
(1, 'Ravi', 'Electronics', 'Jan', 1200),
(2, 'Ravi', 'Electronics', 'Feb', 1500),
(3, 'Ravi', 'Electronics', 'Mar', 1000),

(4, 'Asha', 'Electronics', 'Jan', 900),
(5, 'Asha', 'Electronics', 'Feb', 1100),
(6, 'Asha', 'Electronics', 'Mar', 1300),

(7, 'Neeraj', 'Furniture', 'Jan', 2000),
(8, 'Neeraj', 'Furniture', 'Feb', 1800),
(9, 'Neeraj', 'Furniture', 'Mar', 2200),

(10, 'Alice', 'Furniture', 'Jan', 1600),
(11, 'Alice', 'Furniture', 'Feb', 1900),
(12, 'Alice', 'Furniture', 'Mar', 2100);

SELECT * FROM sales;

SELECT sale_id,emp_name,
SUM(sale_id) OVER(PARTITION BY emp_name) AS total_sum,
AVG(sale_id) OVER(PARTITION BY emp_name) AS Average,
COUNT(sale_id) OVER(PARTITION BY emp_name) AS total_count,
MIN(sale_id) OVER(PARTITION BY emp_name) AS Mininum,
MAX(sale_id) OVER(PARTITION BY emp_name) AS Maximum
FROM sales;           -- without ORDER BY , it gives result unordered (Alphabet wise)

SELECT sale_id,emp_name,
SUM(sale_id) OVER(PARTITION BY emp_name ORDER BY sale_id) AS total_sum,
AVG(sale_id) OVER(PARTITION BY emp_name ORDER BY sale_id) AS Average,
COUNT(sale_id) OVER(PARTITION BY emp_name ORDER BY sale_id) AS total_count,
MIN(sale_id) OVER(PARTITION BY emp_name ORDER BY sale_id) AS Mininum,
MAX(sale_id) OVER(PARTITION BY emp_name ORDER BY sale_id) AS Maximum
FROM sales;  

SELECT sale_id,emp_name,
SUM(sale_id) OVER(PARTITION BY emp_name ORDER BY sale_id) AS total_sum,
AVG(sale_id) OVER(PARTITION BY emp_name ORDER BY sale_id) AS Average,
COUNT(sale_id) OVER(PARTITION BY emp_name ORDER BY sale_id) AS total_count,
MIN(sale_id) OVER(PARTITION BY emp_name ORDER BY sale_id) AS Mininum,
MAX(sale_id) OVER(PARTITION BY emp_name ORDER BY sale_id) AS Maximum
FROM sales
ORDER BY sale_id;

-- Window ORDER BY controls how values accumulate
-- Final ORDER BY controls how rows appear


SELECT sale_id,emp_name,
SUM(sale_id) OVER(PARTITION BY sale_id) AS total_sum,
AVG(sale_id) OVER(PARTITION BY sale_id) AS Average,
COUNT(sale_id) OVER(PARTITION BY sale_id) AS total_count,
MIN(sale_id) OVER(PARTITION BY sale_id) AS Mininum,
MAX(sale_id) OVER(PARTITION BY sale_id) AS Maximum
FROM sales; 

SELECT sale_id,emp_name,
SUM(sale_id) OVER(ORDER BY sale_id ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS total_sum,
AVG(sale_id) OVER(ORDER BY sale_id ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS Average,
COUNT(sale_id) OVER(ORDER BY sale_id ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS total_count,
MIN(sale_id) OVER(ORDER BY sale_id ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS Mininum,
MAX(sale_id) OVER(ORDER BY sale_id ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS Maximum
FROM sales;

SELECT sale_id, emp_name,
SUM(sale_id) OVER() AS total_sum,
AVG(sale_id) OVER() AS Average,
COUNT(sale_id) OVER() AS total_count,
MIN(sale_id) OVER() AS Minimum,
MAX(sale_id) OVER() AS Maximum
FROM sales
ORDER BY sale_id;


CREATE TABLE result(
            id INT PRIMARY KEY,
            name VARCHAR(100),
            marks INT);
INSERT INTO result(id, name, marks)
VALUES (1,'Karan', 95),
       (2,'Vinayak',95),
        (3,'Rohit', 21),
       (4,'Meena',94),
        (5,'rahul', 34),
       (6,'deepika',95),
       (7,'bhumika',99),
       (8,'ALIA',1),
       (9,'Jai',0);
       


            

SELECT id,name, marks,
ROW_NUMBER() OVER(ORDER BY marks DESC),
RANK()  OVER(ORDER BY marks DESC),
DENSE_RANK()  OVER(ORDER BY marks DESC),
PERCENT_RANK()  OVER(ORDER BY marks DESC)
FROM result;

SELECT id,name, marks,
ROW_NUMBER() OVER(ORDER BY marks DESC),    -- performs function in DESC order of marks
RANK()  OVER(ORDER BY marks DESC),
DENSE_RANK()  OVER(ORDER BY marks DESC),
PERCENT_RANK()  OVER(ORDER BY marks DESC)
FROM result
ORDER BY id ASC;   -- gives the result set in ASC order


SELECT * FROM sales;
SELECT sale_id,emp_name,department,sale_amount,
ROW_NUMBER() OVER(PARTITION BY  department ORDER BY sale_amount DESC),
RANK() OVER(PARTITION BY  department ORDER BY sale_amount DESC),
DENSE_RANK()  OVER(PARTITION BY  department ORDER BY sale_amount DESC),
PERCENT_RANK()  OVER(PARTITION BY  department ORDER BY sale_amount DESC)
FROM sales;


SELECT * FROM result;
SELECT id, name, marks,
FIRST_VALUE(marks) OVER(ORDER BY id),
LAST_VALUE(marks) OVER(ORDER BY id),  -- without ROWS BETWEEN UNBOUNDED ...... ,LAST VALUE is not working.. it gives just the value in marks cell
LEAD(marks) OVER(ORDER BY id),
LAG(marks)  OVER(ORDER BY id)
FROM result;

SELECT * FROM result;
SELECT id, name, marks,
FIRST_VALUE(marks) OVER(ORDER BY marks),
LAST_VALUE(marks) OVER(ORDER BY marks), 
LEAD(marks) OVER(ORDER BY marks),
LAG(marks)  OVER(ORDER BY marks)
FROM result;

SELECT * FROM result;
SELECT id, name, marks,
FIRST_VALUE(marks) OVER(ORDER BY id),
LAST_VALUE(marks) OVER(ORDER BY id ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING), -- works properly
LEAD(marks) OVER(ORDER BY id),
LAG(marks)  OVER(ORDER BY id)
FROM result;




























