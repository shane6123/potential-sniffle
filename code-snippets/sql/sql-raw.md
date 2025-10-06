# SQL Raw Queries Cheat Sheet

-- This cheat sheet provides common SQL queries for managing a 'users' table.

```

-- 🔍 Select all users
SELECT * FROM users;

-- 🔍 Select specific columns
SELECT id, name, phone FROM users;

-- 🔍 Select users with a condition
SELECT * FROM users WHERE phone = '9876543210';

-- 🔍 Select users with multiple conditions
SELECT * FROM users WHERE status = 'active' AND role = 'admin';

-- 🔍 Order results (descending by created date)
SELECT * FROM users ORDER BY created_at DESC;

-- 🔍 Limit results (first 10)
SELECT * FROM users LIMIT 10;

-- 🧩 Insert a new user
INSERT INTO users (name, email, phone, password)
VALUES ('John Doe', 'john@example.com', '9876543210', 'hashedpassword123');

-- ✏️ Update a user’s phone number
UPDATE users
SET phone = '9876543211'
WHERE phone = '9598798529';

-- ✏️ Update multiple fields
UPDATE users
SET name = 'Jane Doe', email = 'jane@example.com'
WHERE id = 5;

-- ❌ Delete a user by phone
DELETE FROM users
WHERE phone = '7668827583';

-- ❌ Delete by ID
DELETE FROM users
WHERE id = 10;

-- 🔢 Count users
SELECT COUNT(*) FROM users;

-- 🔢 Count active users
SELECT COUNT(*) FROM users WHERE status = 'active';

-- 🧮 Get max or min values
SELECT MAX(age) AS oldest, MIN(age) AS youngest FROM users;

-- 🧾 Group users by status
SELECT status, COUNT(*) AS total_users
FROM users
GROUP BY status;

-- 🧩 Add a new column
ALTER TABLE users ADD COLUMN last_login DATETIME;

-- 🗑️ Drop a column
ALTER TABLE users DROP COLUMN temp_field;

-- 🚫 Drop a table (be careful!)
DROP TABLE users;
```

# Common SQL Operations

```


-- 🧠 Create (Insert)
INSERT INTO users (name, email, phone, password)
VALUES ('John Doe', 'john@example.com', '9876543210', 'hashedpassword123');

-- 🔍 Read (Select)
SELECT * FROM users;
SELECT id, name, email FROM users WHERE status = 'active';
SELECT * FROM users ORDER BY created_at DESC LIMIT 10;

-- ✏️ Update
UPDATE users
SET phone = '9876543211'
WHERE phone = '9598798529';

UPDATE users
SET name = 'Jane Doe', status = 'inactive'
WHERE id = 5;

-- ❌ Delete
DELETE FROM users WHERE id = 10;
DELETE FROM users WHERE phone = '7668827583';

```

🔗 **JOIN Queries (Combining Tables)**

-- 👥 INNER JOIN (only matching rows)
SELECT users.name, orders.order_id, orders.amount
FROM users
INNER JOIN orders ON users.id = orders.user_id;

-- 👤 LEFT JOIN (all users, even if no orders)
SELECT users.name, orders.order_id
FROM users
LEFT JOIN orders ON users.id = orders.user_id;

-- 🧍 RIGHT JOIN (all orders, even if no user found)
SELECT users.name, orders.order_id
FROM users
RIGHT JOIN orders ON users.id = orders.user_id;

-- 🧩 FULL OUTER JOIN (both sides; may not work in all DBs)
SELECT users.name, orders.order_id
FROM users
FULL OUTER JOIN orders ON users.id = orders.user_id;

-- 🧮 JOIN with WHERE
SELECT u.name, o.amount
FROM users u
JOIN orders o ON u.id = o.user_id
WHERE o.amount > 1000;


🧩 **SQL CRUD (Create, Read, Update, Delete)**

```
-- 🧠 Create (Insert)
INSERT INTO users (name, email, phone, password)
VALUES ('John Doe', 'john@example.com', '9876543210', 'hashedpassword123');

-- 🔍 Read (Select)
SELECT * FROM users;
SELECT id, name, email FROM users WHERE status = 'active';
SELECT * FROM users ORDER BY created_at DESC LIMIT 10;

-- ✏️ Update
UPDATE users
SET phone = '9876543211'
WHERE phone = '9598798529';

UPDATE users
SET name = 'Jane Doe', status = 'inactive'
WHERE id = 5;

-- ❌ Delete
DELETE FROM users WHERE id = 10;
DELETE FROM users WHERE phone = '7668827583';
```

🔗 **JOIN Queries (Combining Tables)**

-- 👥 INNER JOIN (only matching rows)
SELECT users.name, orders.order_id, orders.amount
FROM users
INNER JOIN orders ON users.id = orders.user_id;

-- 👤 LEFT JOIN (all users, even if no orders)
SELECT users.name, orders.order_id
FROM users
LEFT JOIN orders ON users.id = orders.user_id;

-- 🧍 RIGHT JOIN (all orders, even if no user found)
SELECT users.name, orders.order_id
FROM users
RIGHT JOIN orders ON users.id = orders.user_id;

-- 🧩 FULL OUTER JOIN (both sides; may not work in all DBs)
SELECT users.name, orders.order_id
FROM users
FULL OUTER JOIN orders ON users.id = orders.user_id;

-- 🧮 JOIN with WHERE
SELECT u.name, o.amount
FROM users u
JOIN orders o ON u.id = o.user_id
WHERE o.amount > 1000;
```

🧱 **Relationships (Foreign Keys & Table Creation)**
-- 🧩 Create table with a foreign key
CREATE TABLE users (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100),
  email VARCHAR(100) UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
  id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT,
  amount DECIMAL(10, 2),
  order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);
