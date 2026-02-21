
-- SQL Interview Practice File (1 Year Experience)
-- Contains: Table creation, sample data, and practice questions

-- ======================
-- TABLE CREATION
-- ======================

CREATE TABLE employees (
  emp_id INT PRIMARY KEY,
  emp_name VARCHAR(50),
  dept_id INT,
  salary INT,
  joining_date DATE
);

CREATE TABLE departments (
  dept_id INT PRIMARY KEY,
  dept_name VARCHAR(50)
);

CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  customer_name VARCHAR(50),
  city VARCHAR(50)
);

CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  customer_id INT,
  order_date DATE,
  amount INT
);

-- ======================
-- INSERT SAMPLE DATA
-- ======================

INSERT INTO employees VALUES
(1, 'Alice', 101, 50000, '2023-01-10'),
(2, 'Bob', 102, 60000, '2022-07-15'),
(3, 'Charlie', 101, 55000, '2024-02-20'),
(4, 'David', 103, 70000, '2021-09-12'),
(5, 'Eva', 102, 60000, '2023-11-05'),
(6, 'Frank', 103, 45000, '2024-05-01'),
(7, 'Grace', 101, 80000, '2020-12-18'),
(8, 'Helen', 104, 75000, '2022-03-30'),
(9, 'Ivy', 104, 72000, '2023-08-25'),
(10, 'Jack', 102, 60000, '2021-06-14');

INSERT INTO departments VALUES
(101, 'Engineering'),
(102, 'HR'),
(103, 'Finance'),
(104, 'Sales');

INSERT INTO customers VALUES
(1, 'Arjun', 'Kochi'),
(2, 'Meera', 'Trivandrum'),
(3, 'Rahul', 'Kottayam'),
(4, 'Sneha', 'Kozhikode'),
(5, 'Vikram', 'Kochi');

INSERT INTO orders VALUES
(1001, 1, '2024-01-10', 5000),
(1002, 2, '2024-01-12', 7000),
(1003, 1, '2024-02-05', 3000),
(1004, 3, '2024-02-20', 9000),
(1005, 4, '2024-03-15', 4000),
(1006, 2, '2024-03-18', 6500),
(1007, 5, '2024-04-01', 8000),
(1008, 1, '2024-04-12', 2000),
(1009, 3, '2024-05-05', 7500),
(1010, 2, '2024-05-20', 8200);

-- ======================
-- PRACTICE QUESTIONS
-- ======================

-- BASIC
-- 1. Find the second highest salary.
-- 2. List employees with their department names.
-- 3. Count employees in each department.
-- 4. Find employees earning above average salary.

-- INTERMEDIATE
-- 5. Find highest salary employee in each department.
-- 6. Get departments having more than 2 employees.
-- 7. Find duplicate salary records in employees table.
-- 8. Get employees who joined in last 6 months.

-- ADVANCED
-- 9. Find top 3 highest paid employees.
-- 10. Rank employees based on salary.
-- 11. Find employees whose salary is higher than their department average.
-- 12. Get latest order for each customer.

-- SCENARIO
-- 13. Monthly revenue report (month, total_amount).
-- 14. Customers who never placed orders.
-- 15. Find employees who have same salary (self join).

-- WINDOW FUNCTIONS
-- 16. Running total of orders amount by date.
-- 17. Difference between current and previous salary (LAG).
-- 18. Delete duplicate employees but keep latest joining_date.
-- 19. Find gap between consecutive orders per customer.
-- 20. Department-wise salary summary using CASE.
