-- ============================================================
-- Weekly Assignment - MySQL
-- Assignment 1: Database Fundamentals and Table Design
-- Name: Lavanya S
-- ============================================================


-- ============================================================
-- PART A: THEORY ANSWERS


/*
Q1. What is a database in MySQL? Why is it important to organize data into databases?

A database in MySQL is an organized collection of structured data stored
electronically. It allows data to be stored, retrieved, and managed efficiently.

It is important to organize data into databases because:
- It avoids data duplication and inconsistency
- It makes searching and retrieving data fast and easy
- It provides security by controlling who can access the data
- It allows multiple users to access data at the same time
- It keeps related data together in a structured and logical way
*/

-- ------------------------------------------------------------

/*
Q2. Explain the difference between INT and BIGINT.
    When would you prefer one over the other?

INT:
- Stores whole numbers from -2,147,483,648 to 2,147,483,647
- Uses 4 bytes of storage
- Used for normal numbers like age, salary, quantity

BIGINT:
- Stores very large whole numbers from -9,223,372,036,854,775,808
  to 9,223,372,036,854,775,807
- Uses 8 bytes of storage
- Used for very large numbers like population count, transaction IDs,
  or social media like counts

Prefer INT for regular smaller numbers to save storage space.
Prefer BIGINT when values can exceed the INT range, such as
phone numbers, national IDs, or large financial figures.
*/

-- ------------------------------------------------------------

/*
Q3. What is a PRIMARY KEY? Mention two rules that a primary key must follow.

A PRIMARY KEY is a column (or combination of columns) that uniquely
identifies each row in a table. No two rows can have the same primary key value.

Two rules a PRIMARY KEY must follow:
1. It must be UNIQUE — no two rows can have the same value in the primary key column.
2. It cannot be NULL — the primary key column must always have a value.
*/

-- ------------------------------------------------------------

/*
Q4. Differentiate between CHAR and VARCHAR with one practical example.

CHAR:
- Fixed-length data type
- Always uses the defined number of characters (pads with spaces if shorter)
- Faster for fixed-length data
- Example: CHAR(10) always uses 10 characters of storage

VARCHAR:
- Variable-length data type
- Uses only as much space as the actual data requires
- More efficient for variable-length data
- Example: VARCHAR(100) uses only the space needed

Practical Example:
- department CHAR(10)   → stores 'HR' as 'HR        ' (padded to 10 chars)
- emp_name VARCHAR(50)  → stores 'Lavanya' as 'Lavanya' (only 7 chars used)

Use CHAR for fixed-length values like gender codes, country codes.
Use VARCHAR for variable-length values like names, email addresses.
*/

-- ------------------------------------------------------------

/*
Q5. What is the purpose of NOT NULL and UNIQUE constraints?

NOT NULL:
- Ensures that a column cannot have an empty (NULL) value
- Every row must have a value for that column
- Example: emp_name VARCHAR(50) NOT NULL
  → Every employee must have a name

UNIQUE:
- Ensures that all values in a column are different from each other
- No two rows can have the same value in that column
- Example: email VARCHAR(100) UNIQUE
  → No two employees can have the same email address

Together, NOT NULL ensures data is always present and
UNIQUE ensures data is never duplicated.
*/


-- ============================================================
-- PART B: SQL CODING


-- B1. Create a database named company_db
CREATE DATABASE company_db;

-- ------------------------------------------------------------

-- B2. Display all available databases
SHOW DATABASES;

-- ------------------------------------------------------------

-- B3. Switch to the company_db database
USE company_db;

-- ------------------------------------------------------------

-- B4. Create a table named employees
CREATE TABLE employees (
    emp_id       INT          PRIMARY KEY,
    emp_name     VARCHAR(50)  NOT NULL,
    email        VARCHAR(100) UNIQUE,
    department   CHAR(10),
    salary       INT,
    joining_date DATE,
    created_at   DATETIME
);

-- ------------------------------------------------------------

-- B5. Insert at least 5 employee records
INSERT INTO employees (emp_id, emp_name, email, department, salary, joining_date, created_at)
VALUES
    (1, 'Lavanya S',      'lavanya@company.com',   'IT',        55000, '2022-06-15', '2022-06-15 09:00:00'),
    (2, 'Ravi Kumar',     'ravi@company.com',      'HR',        45000, '2021-03-10', '2021-03-10 10:30:00'),
    (3, 'Priya Nair',     'priya@company.com',     'Finance',   60000, '2020-11-20', '2020-11-20 08:45:00'),
    (4, 'Arjun Mehta',    'arjun@company.com',     'IT',        70000, '2023-01-05', '2023-01-05 11:00:00'),
    (5, 'Sneha Sharma',   'sneha@company.com',     'Marketing', 48000, '2022-09-01', '2022-09-01 09:30:00'),
    (6, 'Kiran Raj',      'kiran@company.com',     'HR',        42000, '2021-07-15', '2021-07-15 10:00:00'),
    (7, 'Meena Pillai',   'meena@company.com',     'Finance',   65000, '2019-05-22', '2019-05-22 08:00:00');

-- ------------------------------------------------------------

-- B6. Display all records from the employees table
SELECT * FROM employees;

-- ------------------------------------------------------------

-- B7. Use DESCRIBE to verify the table structure
DESCRIBE employees;

-- ------------------------------------------------------------

-- B8. Drop the table employees
DROP TABLE employees;

-- ------------------------------------------------------------

-- B9. Drop the database company_db
DROP DATABASE company_db;




