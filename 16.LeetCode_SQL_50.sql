                                               // BASIC SELECT 
-- Leetcode : 175. Combine Two Tables
// Link : https://leetcode.com/problems/combine-two-tables/

SELECT Person.firsTName, Person.lastName, Address.city, Address.state
FROM Person LEFT JOIN Address
ON person.personid=Address.personid;




-- 182. Duplicate Emails
// Link : https://leetcode.com/problems/duplicate-emails/

SELECT email
FROM Person
GROUP BY email
HAVING COUNT(*)>1;


-- 183. Customers Who Never Order
// Link : https://leetcode.com/problems/customers-who-never-order/
SELECT Customers.name AS Customers
FROM customers LEFT JOIN Orders
ON customers.id=orders.customerId
WHERE customerId IS NULL;


-- 1757. Recyclable and Low Fat Products
// Link : https://leetcode.com/problems/recyclable-and-low-fat-products/
SELECT product_id 
FROM Products
WHERE low_fats='Y' AND recyclable='Y';

-- 584. Find Customer Referee
// Link : https://leetcode.com/problems/find-customer-referee/
SELECT name 
FROM Customer
WHERE referee_id IS NULL OR referee_id != 2;

SELECT name 
FROM Customer
WHERE referee_id IS NULL OR referee_id <> 2; -- Both != and <> work for not equal comparison

SELECT name 
FROM Customer
WHERE referee_id = NULL OR referee_id != 2; -- This will not work because NULL comparison should be done using IS NULL





-- 595. Big Countries
// Link : https://leetcode.com/problems/big-countries/
SELECT name , population, area
FROM world
WHERE area >= 3000000 OR population >= 25000000;



-- 1148. Article Views I
// Link : https://leetcode.com/problems/article-views-i/
-- Normal Solution
SELECT DISTINCT author_id AS id
FROM views
WHERE author_id=viewer_id
ORDER BY author_id;

-- SELF JOIN Solution
SELECT  DISTINCT v1.author_id AS id
FROM views v1 INNER JOIN views v2
ON v1.author_id= v2.viewer_id
WHERE v1.author_id =v2.author_id
ORDER BY v1.author_id ASC;



-- 1683. Invalid Tweets
// Link : https://leetcode.com/problems/invalid-tweets/
SELECT tweet_id
FROM Tweets
WHERE LENGTH(content) >15;  -- strictly greater than 15



                             // JOINS 

-- 1378. Replace Employee ID With The Unique Identifier
// Link : https://leetcode.com/problems/replace-employee-id-with-the-unique-identifier/
SELECT e2.unique_id , e1.name
FROM employees e1 LEFT JOIN employeeUNI e2
ON e1.id =e2.id;

-- 1068. Product Sales Analysis I
// Link : https://leetcode.com/problems/product-sales-analysis-i/
SELECT p.product_name , s.year, s.price
FROM Sales s LEFT JOIN Product p
ON s.product_id = p.product_id;



-- 1581. Customer Who Visited but Did Not Make Any Transactions
// Link : https://leetcode.com/problems/customer-who-visited-but-did-not-make-any-transactions/
SELECT v.customer_id, COUNT(*) AS count_no_trans
FROM Visits v LEFT JOIN Transactions t
ON v.visit_id = t.visit_id
WHERE t.transaction_id IS NULL
GROUP BY v.customer_id;



--197. Rising Temperature
// Link : https://leetcode.com/problems/rising-temperature/
-- SELF JOIN Approach
SELECT w1.id
FROM Weather w1 JOIN Weather w2           -- SELF JOIN 
ON DATEDIFF(w1.recordDate,w2.recordDate) =1  -- its previous dates (yesterday), not caompare with just any previous date
WHERE w1.temperature> w2.temperature;


-- Using LAG() Function 
-- Nested Query
SELECT id 
FROM (
     SELECT id, recordDate, temperature,
     LAG(temperature) OVER (ORDER BY recordDate) as prev_temp,
     LAG(recordDate) OVER (ORDER BY recordDate) as prev_date
     FROM Weather 
) w -- we have to give alias for temporary table created
WHERE DATEDIFF(recordDate,prev_date) =1 AND temperature> prev_temp;
--  LAG(temperature) OVER (ORDER BY recordDate) as prev_temp
-- ORDER BY recordDate is liye because temp ka koi order matter nhi kar raha , we have to check for just yesterday


-- 1661. Average Time of Process per Machine : https://leetcode.com/problems/average-time-of-process-per-machine/ 
select a1.machine_id, ROUND(avg(a2.timestamp-a1.timestamp),3) as processing_time
from activity a1 join activity a2
on a1.machine_id=a2.machine_id and
   a1.process_id=a2.process_id and
   a1.activity_type='start' and
   a2.activity_type='end'
group by a1.machine_id;


-- 577. Employee Bonus : https://leetcode.com/problems/employee-bonus/
select e.name, b.bonus
from Employee e left join Bonus b
on e.empId =b.empId
where b.bonus<1000 OR b.bonus is null;


-- 1280. Students and Examinations : https://leetcode.com/problems/students-and-examinations/
select st.student_id ,st.student_name,sub.subject_name ,count(ex.subject_name) as attended_exams 
from students st cross join subjects sub left join examinations ex
on st.student_id= ex.student_id and 
   ex.subject_name= sub.subject_name
group by st.student_id,sub.subject_name
order by st.student_id ASC, sub.subject_name ASC;



-- 570. Managers with at Least 5 Direct Reports
select e1.name  
from employee e1 join employee e2
on e1.id=e2.managerId
group by e2.managerId
having count(*)>=5;



-- 1934. Confirmation Rate : https://leetcode.com/problems/confirmation-rate/
select s.user_id, round(AVG(if (c.action='confirmed',1,0)),2)  as confirmation_rate
from signups s left join confirmations c
on s.user_id=c.user_id
group by s.user_id;




                                   // Basic Aggregate Functions

-- 620. Not Boring Movies : https://leetcode.com/problems/not-boring-movies/
select * 
from cinema
where mod(id,2)!=0 and description != 'boring'
order by rating desc;

-- 1251. Average Selling Price : https://leetcode.com/problems/average-selling-price/
select p.product_id, ifnull(round(sum(p.price*u.units)/sum(u.units),2),0) as average_price
from prices p left join UnitsSold u
on p.product_id=u.product_id and
   u.purchase_date between p.start_date and p.end_date
group by p.product_id;

-- 1075. Project Employees I : https://leetcode.com/problems/project-employees-i/
select p.project_id, round(avg(e.experience_years),2) as average_years
from project p left join employee e
on p.employee_id=e.employee_id
group by p.project_id;

-- 1633. Percentage of Users Attended a Contest : https://leetcode.com/problems/percentage-of-users-attended-a-contest/
select contest_id, round(((count(contest_id)/(select count(user_id) from users))*100),2) as percentage
from register
group by contest_id
order by percentage DESC, contest_id ASC;


-- 1211. Queries Quality and Percentage of Good Queries : https://leetcode.com/problems/queries-quality-and-percentage-of-good-queries/
select query_name,round(avg(rating/position),2) as quality,
        round(avg(if(rating<3,1,0))*100,2) as poor_query_percentage
from queries
group by query_name;

-- 1193. Monthly Transactions I : https://leetcode.com/problems/monthly-transactions-i/
select  DATE_FORMAT(trans_date, '%Y-%m') as month, country,
count(id) as trans_count, 
sum(if(state='approved',1,0)) as approved_count, 
sum(amount) as trans_total_amount ,
sum(if(state='approved',amount,0)) as approved_total_amount 
from transactions
group by DATE_FORMAT(trans_date, '%Y-%m'),country;

-- 1174. Immediate Food Delivery II : https://leetcode.com/problems/immediate-food-delivery-ii/
# Write your MySQL query statement below
SELECT 
    ROUND(avg(IF(min_order_date = min_customer_pref_delivery_date, 1, 0)) * 100 , 2) AS immediate_percentage 
FROM (SELECT MIN(order_date) AS min_order_date, MIN(customer_pref_delivery_date) AS min_customer_pref_delivery_date 
    FROM Delivery 
    GROUP BY customer_id) AS min_delivery_table;

-- 550. Game Play Analysis IV : https://leetcode.com/problems/game-play-analysis-iv/
select ROUND((Count(a.player_id)/(SELECT count(DISTINCT player_id) from activity)),2) as fraction
     
from activity a  join ( select player_id,MIN(event_date) as min_date
                            from activity
                            group by player_id
                           )t
on a.player_id=t.player_id and
   DATEDIFF(a.event_date,t.min_date)=1;

 


                                // Sorting and Grouping


-- 2356. Number of Unique Subjects Taught by Each Teacher : https://leetcode.com/problems/number-of-unique-subjects-taught-by-each-teacher/
select teacher_id, count(distinct subject_id) as cnt
from teacher
group by teacher_id;


-- 1141. User Activity for the Past 30 Days I : https://leetcode.com/problems/user-activity-for-the-past-30-days-i/
select activity_date as day, count(distinct user_id) as active_users
from activity
where activity_date between '2019-06-28' and  '2019-07-27'
group by activity_date;

 
 -- 1070. Product Sales Analysis III  : https://leetcode.com/problems/product-sales-analysis-iii/
select product_id, year as first_year , quantity , price 
from sales
where ((product_id,year) IN (select  product_id ,min(year) as first_year  
                          from sales
                           group by product_id));


 -- 596. Classes With at Least 5 Students : https://leetcode.com/problems/classes-with-at-least-5-students/
select class
from courses
group by class
having count(class)>=5;

-- 1729. Find Followers Count : https://leetcode.com/problems/find-followers-count/
select user_id, count(user_id) as followers_count
from followers
group by user_id
order by user_id ASC;

-- 619. Biggest Single Number : https://leetcode.com/problems/biggest-single-number/
select max(num) as num
from (select num
    from MyNumbers
    group by num
    having count(num)=1
       )t;

-- 1045. Customers Who Bought All Products : https://leetcode.com/problems/customers-who-bought-all-products/
select customer_id
from customer
group by customer_id
having count(distinct product_key) = (select count(*) from product);


 


                        // Advanced Select and Joins

-- 1731. The Number of Employees Which Report to Each Employee
select e1.employee_id, e1.name,count(e2.reports_to) as reports_count,
      round(avg(e2.age)) as average_age
from employees e1 join employees e2
on e1.employee_id = e2.reports_to
group by e1.employee_id
order by e1.employee_id

-- 1789. Primary Department for Each Employee  :   https://leetcode.com/problems/primary-department-for-each-employee/
SELECT employee_id, department_id
FROM Employee
WHERE primary_flag = 'Y'

UNION

SELECT employee_id, department_id
FROM Employee
GROUP BY employee_id
HAVING COUNT(*) = 1;


-- 610. Triangle Judgement : https://leetcode.com/problems/triangle-judgement/
select *, case 
              WHEN (x+y)>z AND (y+z)>x AND (x+z)>y THEN 'Yes'
              ELSE 'No' END as triangle
     
from triangle;

-- 180. Consecutive Numbers : https://leetcode.com/problems/consecutive-numbers/
select distinct num as ConsecutiveNums
FROM(SELECT id ,num,
           LAG(num) OVER (ORDER BY id) AS prev,
           Lead(num) OVER (ORDER BY id) AS next
    FROM Logs)t
where num=prev and prev=next ;

select l1.num as ConsecutiveNums
from logs l1 , logs l2, logs l3
where l2.id-l1.id=1 AND
   l3.id-l2.id=1 AND
   l1.num=l2.num AND
   l2.num=l3.num AND
   l1.num=l3.num
group by l1.num;


-- 1164. Product Price at a Given Date    : https://leetcode.com/problems/product-price-at-a-given-date/
select product_id ,new_price as  price
from products
where (product_id,change_date) IN (select product_id, max(change_date) 
                                   from products
                                   where change_date <='2019-08-16'
                                   group by product_id)
UNION 

SELECT product_id, 10 AS price
FROM Products
GROUP BY product_id
HAVING MIN(change_date) > '2019-08-16';

-- 1204. Last Person to Fit in the Bus : https://leetcode.com/problems/last-person-to-fit-in-the-bus/
select person_name 
from (select * , sum(weight) OVER (ORDER BY turn ASC) as running_weight
      from queue)t
where running_weight <=1000
order by turn desc
limit 1;

-- 1907. Count Salary Categories : https://leetcode.com/problems/count-salary-categories/
select "Low Salary" as category, sum(if(income<20000,1,0))as accounts_count
from accounts
UNION

select "Average Salary" as category,sum(if(income between 20000 and 50000,1,0))as accounts_count
from accounts
UniON

select "High Salary" as category, sum(if(income>50000,1,0))as accounts_count
from accounts;



                     


                                  // Subqueries
                     
-- 1978. Employees Whose Manager Left the Company : https://leetcode.com/problems/employees-whose-manager-left-the-company/
select employee_id
from employees
where salary <30000 and manager_id NOT IN (select employee_id from employees)
order by employee_id;

-- 626. Exchange Seats  : https://leetcode.com/problems/exchange-seats/
select  CASE WHEN id=(select count(*) from seat) AND id%2=1 THEN id
             WHEN id%2=1 THEN id+1
                        ELSE id-1
             END as id,
        student
from seat
order by id;
        
-- 1341. Movie Rating : https://leetcode.com/problems/movie-rating/
(select u.name as results
from users u right join MovieRating mr
on u.user_id=mr.user_id
group by mr.user_id
order by  count(mr.user_id) DESC, u.name ASC
LIMIT 1)

UNION ALL  -- movie and user name can be same so use UNION ALL 

(select m.title as results
from Movies m RIGHT JOIN MovieRating mr
on m.movie_id=mr.movie_id
where mr.created_at LIKE '2020-02%'
group by m.movie_id
order by avg(mr.rating) DESC, m.title ASC
LIMIT 1)
;


-- 1321. Restaurant Growth : https://leetcode.com/problems/restaurant-growth/
select DISTINCT visited_on,
       (SELECT SUM(amount)
       FROM  customer
       WHERE visited_on BETWEEN DATE_SUB(c.visited_on,INTERVAL 6 DAY) AND c.visited_on)
       as amount,

       ROUND(
       (SELECT SUM(amount)/7
       FROM  customer 
       WHERE visited_on BETWEEN DATE_SUB(c.visited_on,INTERVAL 6 DAY) AND c.visited_on)
       ,2)
       as average_amount

from customer c
where visited_on >= (select DATE_ADD(MIN(visited_on), INTERVAL 6 DAY)
                     from customer)
order by visited_on ASC;

-- 602. Friend Requests II: Who Has the Most Friends : https://leetcode.com/problems/friend-requests-ii-who-has-the-most-friends/
SELECT id, count(id) as num
FROM  (select requester_id as id
       from RequestAccepted

        UNION ALL

        select accepter_id as id
        from RequestAccepted)t
GROUP BY id
ORDER BY count(id) desc
LIMIT 1;

-- 585. Investments in 2016 : https://leetcode.com/problems/investments-in-2016/
select ROUND(sum(tiv_2016),2) as tiv_2016
from insurance
where tiv_2015 IN (select tiv_2015
                   from insurance
                   group by tiv_2015
                   having count(tiv_2015)>1)
       and
       (lat,lon) IN (select lat,lon
                     from insurance
                     group by lat,lon
                     having count(*)=1);


-- 185. Department Top Three Salaries :   https://leetcode.com/problems/department-top-three-salaries/
SELECT Department,Employee,  Salary 
FROM ( select d.name as department, e.name as employee, e.salary as salary,
              DENSE_RANK() OVER (PARTITION BY e.departmentId ORDER BY e.salary DESC) as ranks
       from employee e left join department d
       on e.departmentId = d.id) as t
WHERE ranks<=3;






                          // Advanced String Functions / Regex / Clause


-- 1667. Fix Names in a Table : https://leetcode.com/problems/fix-names-in-a-table/
select user_id,CONCAT(UPPER(left(name,1)), LOWER(substring(name,2))) as name
from users
order by user_id;

-- 1527. Patients With a Condition : https://leetcode.com/problems/patients-with-a-condition/
select patient_id, patient_name , conditions  
from patients
where conditions LIKE 'DIAB1%' OR conditions LIKE '% DIAB1%';

-- 196. Delete Duplicate Emails : https://leetcode.com/problems/delete-duplicate-emails/
delete p1 
from person p1 join person p2
on p1.email=p2.email and p1.id>p2.id;

--1484. Group Sold Products By The Date : https://leetcode.com/problems/group-sold-products-by-the-date/
select sell_date, count( distinct product) as num_sold,
      GROUP_CONCAT(distinct product order by product separator ',' ) as products
from activities
group by sell_date
order by sell_date;

-- 1327. List the Products Ordered in a Period : https://leetcode.com/problems/list-the-products-ordered-in-a-period/
select p.product_name , sum(unit) as unit
from products p left join orders o
on p.product_id=o.product_id
where o.order_date like '2020-02%'
group by p.product_id
having sum(unit)>=100;

-- 1517. Find Users With Valid E-Mails : https://leetcode.com/problems/find-users-with-valid-e-mails/
SELECT *
FROM Users
WHERE REGEXP_LIKE(mail, '^[A-Za-z][A-Za-z0-9_.-]*@leetcode[.]com$', 'c');
-- ^                     ->start of the expression
-- [A-Za-z]              → must start with a letter
-- [A-Za-z0-9_.-]*       → followed by 0 or more allowed chars
-- @leetcode[.]com       → must end with @leetcode.com
-- $                      ->end of the expression

-- [.] as  a real dot, not any type of  character
-- 'c' = case-sensitive


