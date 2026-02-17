CREATE DATABASE startersql;
USE startersql;
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    gender ENUM('Male', 'Female', 'Other'),
    date_of_birth DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
SELECT * FROM users;

											-- ALTERING THE TABLE

RENAME TABLE users TO programmers;
RENAME TABLE programmers TO users;

ALTER TABLE users
ADD COLUMN isActive BOOLEAN DEFAULT TRUE;

ALTER TABLE users
DROP COLUMN isActive;    -- no need to define datatype

ALTER TABLE users
MODIFY COLUMN name VARCHAR(200);

ALTER TABLE users
MODIFY COLUMN email VARCHAR(100) AFTER id;   -- move the position of column

ALTER TABLE users
MODIFY COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP FIRST;   -- move the position of column


                                                     -- INSERTION 
INSERT INTO users
VALUES(DEFAULT,DEFAULT,"karanyadav04072004@gmail.com", "Karan Yadav","Male", "2004-07-04"); 

INSERT INTO users
VALUES(DEFAULT,NULL,"deepika04072004@gmail.com", "Deepika", "Female", "2004-07-04");

INSERT INTO users(name,email,gender,date_of_birth,created_at)
VALUES("Priyanka" ,"priya042gmail.com", "FEMALE" ,"2002-03-09", DEFAULT),
       ("Vinayak" ,"vinayak42gmail.com", "MALE" ,"2000-01-01", DEFAULT),
       ("Rohit" ,"rohit42gmail.com", "MALE" ,"3000-03-09", "1999-09-08 12:23:45"),
       ("Bikash" ,"bikash42gmail.com", "Male" ,"2002-03-09", "2023-09-08 01:23:45");


SELECT * FROM users;


























