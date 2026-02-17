																	-- Stored Procedures 
-- A stored procedure is a set of SQL statements that are saved in the database and can be run (executed) whenever needed using just one command.
-- In simple words:
-- A stored procedure is like a reusable program inside the database — once created, you can call it again and again instead of writing the same SQL queries each time.

-- Why Change the Delimiter?
-- By default, MySQL uses ; to end SQL statements.
-- But when defining stored procedures, we use ; inside the procedure as well. This can confuse MySQL. 
-- To avoid this, we temporarily change the delimiter (e.g. to $$ or //) while creating the procedure.

Use startersql;

DELIMITER $$

CREATE PROCEDURE AddUser(
    IN p_name VARCHAR(100), -- Input parameters are declared using the IN keyword.
    IN p_email VARCHAR(100),
    IN p_gender ENUM('Male', 'Female', 'Other'),
    IN p_dob DATE,
    IN p_salary INT
)
BEGIN
    INSERT INTO user (name, email, gender, date_of_birth, salary)
    VALUES (p_name, p_email, p_gender, p_dob, p_salary);
END $$

DELIMITER ;

-- CALLING THE PROCEDURES
CALL AddUser('Kiran Sharma', 'kiran@example.com', 'Female', '1994-06-15', 72000);

-- DROPPING THE PROCEDURES
DROP PROCEDURE AddUser;

SHOW PROCEDURE STATUS WHERE Db = 'startersql';


