																	-- Foreign Keys 
-- A foreign key is a column that creates a link between two tables. It ensures that the value in one table must match a value in another table.
-- foreign key can have duplicate values , but value is from the referenced column only
-- a foreign key can contain NULL values (unless the column is defined NOT NULL)

-- Imagine this scenario:
-- You have a users table. Now you want to store each user's address. Instead of putting address columns inside the users table,
--  you create a separate addresses table, and link it to users using a foreign key.


-- Let’s create an addresses table where each address belongs to a user.

CREATE TABLE addresses (
    id INT AUTO_INCREMENT PRIMARY KEY, -- id for addresses table itself 
    user_id INT,                        -- foreign key : id is taken from other table (means value of user_id is only from users.id , it can be null , it can be duplicate values
    street VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    pincode VARCHAR(10),
    CONSTRAINT f_key FOREIGN KEY (user_id) REFERENCES users(id)
);
INSERT INTO addresses (user_id, street, city, state, pincode)
VALUES
(1, '221B MG Road', 'Mumbai', 'Maharashtra', '400001'),
(22, '14 Park Street', 'Kolkata', 'West Bengal', '700016'),
(3, '32 Residency Road', 'Bengaluru', 'Karnataka', '560025'),
(24, '5 North Usman Road', 'Chennai', 'Tamil Nadu', '600017'),
(5, '17 Hazratganj', 'Lucknow', 'Uttar Pradesh', '226001'),
(6, '55 Banjara Hills', 'Hyderabad', 'Telangana', '500034'),
(7, '88 Connaught Place', 'Delhi', 'Delhi', '110001'),
(8, '10 MG Marg', 'Dehradun', 'Uttarakhand', '248001'),
(9, '23 Brigade Road', 'Bengaluru', 'Karnataka', '560025'),
(10, '45 Marine Drive', 'Mumbai', 'Maharashtra', '400020'),
(11, '67 Ashoka Road', 'Delhi', 'Delhi', '110001'),
(12, '89 MG Road', 'Pune', 'Maharashtra', '411001'),
(13, '12 Brigade Road', 'Bengaluru', 'Karnataka', '560025'),
(14, '34 Park Street', 'Kolkata', 'West Bengal', '700016'),
(15, '56 Connaught Place', 'Delhi', 'Delhi', '110001'),
(16, '78 Marine Drive', 'Mumbai', 'Maharashtra', '400020'),
(17, '90 MG Marg', 'Dehradun', 'Uttarakhand', '248001'),
(18, '11 North Usman Road', 'Chennai', 'Tamil Nadu', '600017'),
(19, '33 Residency Road', 'Bengaluru', 'Karnataka', '560025'),
(20, '22 Hazratganj', 'Lucknow', 'Uttar Pradesh', '226001');

SELECT * FROM users;
SELECT * FROM addresses;

INSERT INTO addresses (user_id, street, city, state, pincode)
VALUES (22,'34 Ravidass Nagar','Hoshiarpur','Punjab','146001');   -- CAN INSERT THE DUPLICATE user_id

INSERT INTO addresses (user_id, street, city, state, pincode)
VALUES (NULL,'34 Ravidass Nagar','Bathinda','Punjab','146001');  -- ALSO CAN INSERT NULL user_id

INSERT INTO addresses (user_id, street, city, state, pincode)
VALUES (89,'34 Ravidass Nagar','Hoshiarpur','Punjab','146001');  -- CANNOT INSERT THE user_id WHICH IS NOT EXIST IN THE PRIMARY TABLE(REFERCED TABLE)



-- Dropping a Foreign Key
-- To drop a foreign key, you need to know its constraint name. MySQL auto-generates it if you don’t specify one, or you can name it yourself:
-- To drop it:
ALTER TABLE addresses
DROP FOREIGN KEY f_key;

-- Adding a Foreign Key Later (Using ALTER)
-- Suppose the foreign key was not defined during table creation. You can add it later using ALTER TABLE:

ALTER TABLE addresses
ADD CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES users(id);


-- ON DELETE Option	Behavior
--   ON DELETE RESTRICT:	Prevents deletion of parent if child exists (default)
--  ON DELETE CASCADE	: Deletes all related rows in child table
--   ON DELETE SET NULL	: Sets the foreign key to NULL in the child table

-- Adding ON DELETE Action
-- By default, if you delete a user from user table that has related addresses in , MySQL will throw an error.
-- You can control this behavior with CASCADING

-- If you want addresses to be automatically deleted when the user is deleted:

ALTER TABLE addresses
MODIFY CONSTRAINT f_key FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE; -- MySQL does not support MODIFY CONSTRAINT.
 -- You cannot directly “edit” a foreign key — you must drop and recreate it.
 
-- 1ST STEP : DROP THE OLD FROEIGN KEY
ALTER TABLE addresses
DROP FOREIGN KEY f_Key;

-- 2ND STEP : RECREATE IT
ALTER TABLE addresses
ADD CONSTRAINT f_key FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE;

-- When you delete a user from the users table , MySQL automatically deletes all related rows in the addresses table where user_id = 5.
DELETE FROM users WHERE id = 5;

SELECT * FROM users;
SELECT * FROM addresses;


➡️ 








