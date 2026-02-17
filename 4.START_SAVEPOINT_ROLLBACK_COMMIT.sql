USE startersql;

                                        -- Transactions and AutoCommit
-- By default, MySQL operates in AutoCommit mode. This means that every SQL statement is treated as a transaction
-- and is committed automatically.
--  for more control over when changes are saved, you can turn AutoCommit off and manage transactions manually.

									-- To disable AutoCommit:
SET AUTOCOMMIT =0; 
-- This turns off AutoCommit,changes you make won't be saved to the database unless you explicitly tell MySQL to commit them.


                                 --  COMMIT — Save Changes to the Database
-- Once you’ve made changes and you’re confident that everything is correct,
 -- you can use the COMMIT command to save those changes PERMANENTLY
 
 COMMIT;
 
                        --  ROLLBACK — Revert Changes to the Last Safe Point(LAST COMMIT)
-- If you make an error or decide you don't want to save your changes,
 -- you can rollback the transaction to its previous state.(JAHA TAK LAST COMMIT KIA THA)
 
 ROLLBACK;
 
												-- EXAMPLE
SET autocommit = 0;

SELECT * FROM USERS;

UPDATE users 
SET salary = 8
WHERE id = 5;

ROLLBACK;

SELECT * FROM USERS;


											-- SAVEPOINT
-- Creates a temporary checkpoint inside a transaction.
-- You can roll back only to that point instead of the entire transaction.

START TRANSACTION;

UPDATE users
SET salary = salary + 1000
WHERE gender = 'Male';

SAVEPOINT step1;

UPDATE users 
SET salary = salary + 2000 
WHERE gender = 'Female';

SAVEPOINT step2;

ROLLBACK TO step1;

COMMIT;

-- You gave ₹1000 raise to Males → savepoint step1
-- Then ₹2000 raise to Females → savepoint step2
-- You realize female update was wrong → so rollback to step1 only
-- Now only the male salary update remains
-- Then commit it permanently





