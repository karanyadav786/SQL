USE startersql;

                                        -- DROPPING PRIMARY KEY 
				-- This may fail if the primary key is being used elsewhere (like in a foreign key or auto_increment column).

ALTER TABLE users
DROP PRIMARY KEY; -- we cannot drop primary key because in our table there can be only AUTO INCREMENT COLUMN and it must be PRIMARY KEY

CREATE TABLE random(uid INT PRIMARY KEY,
					name VARCHAR(20) ,
                    email VARCHAR(20) UNIQUE NOT NULL
                    );
DESC random;

ALTER TABLE random
DROP PRIMARY KEY;  -- we can DROP PRIMARY KEY beacuse it is not associated with anything

                          -- To drop a UNIQUE constraint
ALTER TABLE users 
DROP INDEX email;

DESC random;


                                       -- AUTO INCREMENT
-- In MySQL, a PRIMARY KEY is often used with the AUTO_INCREMENT attribute to automatically generate unique values for new rows.

CREATE TABLE random2 (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100)
);

-- This means that every time you insert a new row, MySQL will automatically assign a unique value to the id column. 
-- You can change the starting value of AUTO_INCREMENT using:

ALTER TABLE users 
AUTO_INCREMENT = 1000;

                  


