																	--  Indexes
-- Indexes in MySQL are used to speed up data retrieval. 
-- just like in book there are indexes gives in INDEX page for each chapters. We can see index of chapter and then go to that page number directly. No need to serach for all the pages
-- helping the database engine find rows faster,  especially for searches, filters, and joins.
-- PRIMARY KEY automattically made INDEXES
-- Important Notes
-- Indexes consume extra disk space
-- Indexes slow down INSERT, UPDATE, and DELETE operations  because the index must be updated after any insertion/ deletion of row

-- Viewing Indexes on a Table : This shows all the indexes currently defined on the users table, including the automatically created primary key index.
SHOW INDEXES FROM user;



-- Creating a Single-Column Index : Suppose you're frequently searching users by their email. You can speed this up by indexing the email column.
CREATE INDEX idx_email
ON users(email);

-- Improves performance of queries like
SELECT * FROM users WHERE email = 'example@example.com';


-- Creating a Multi-Column Index: If you often query users using both gender and salary, a multi-column index is more efficient than separate indexes.

CREATE INDEX idx_gender_salary
 ON users(gender, salary);

SELECT * FROM user
WHERE gender = 'Female' AND salary > 70000;

-- Index Order Matters
-- For a multi-column index on (gender, salary):
-- This works efficiently: WHERE gender = 'Female' AND salary > 70000
-- But this may not use the index effectively: WHERE salary > 70000 , Because the first column in the index (gender) is missing in the filter.

-- Dropping an Index
DROP INDEX idx_email ON users;

