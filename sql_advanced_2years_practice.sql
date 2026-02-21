
-- SQL Interview Practice (2 Years Experience - Advanced Level)
-- New schema, data, and next-level questions

-- ======================
-- TABLE CREATION
-- ======================

CREATE TABLE projects (
  project_id INT PRIMARY KEY,
  project_name VARCHAR(100),
  start_date DATE,
  end_date DATE,
  budget INT
);

CREATE TABLE employees_adv (
  emp_id INT PRIMARY KEY,
  emp_name VARCHAR(50),
  role VARCHAR(50),
  salary INT,
  manager_id INT
);

CREATE TABLE assignments (
  assignment_id INT PRIMARY KEY,
  emp_id INT,
  project_id INT,
  assigned_date DATE,
  hours_worked INT
);

CREATE TABLE payments (
  payment_id INT PRIMARY KEY,
  project_id INT,
  payment_date DATE,
  amount INT
);

-- ======================
-- INSERT SAMPLE DATA
-- ======================

INSERT INTO projects VALUES
(1, 'ERP System', '2023-01-01', '2024-06-30', 500000),
(2, 'Mobile App', '2023-03-15', '2024-03-31', 300000),
(3, 'Website Revamp', '2023-07-01', '2024-01-31', 150000),
(4, 'AI Chatbot', '2024-02-01', '2024-12-31', 400000);

INSERT INTO employees_adv VALUES
(1, 'Alice', 'Developer', 70000, NULL),
(2, 'Bob', 'Developer', 65000, 1),
(3, 'Charlie', 'QA', 50000, 1),
(4, 'David', 'Manager', 90000, NULL),
(5, 'Eva', 'Developer', 72000, 4),
(6, 'Frank', 'QA', 52000, 4),
(7, 'Grace', 'DevOps', 80000, 4),
(8, 'Helen', 'Developer', 68000, 1);

INSERT INTO assignments VALUES
(1, 1, 1, '2023-01-05', 120),
(2, 2, 1, '2023-01-10', 100),
(3, 3, 1, '2023-02-01', 80),
(4, 5, 2, '2023-03-20', 150),
(5, 6, 2, '2023-04-01', 90),
(6, 7, 3, '2023-07-05', 110),
(7, 8, 3, '2023-07-10', 95),
(8, 1, 4, '2024-02-10', 130),
(9, 2, 4, '2024-02-15', 125);

INSERT INTO payments VALUES
(1, 1, '2023-02-01', 100000),
(2, 1, '2023-05-01', 150000),
(3, 2, '2023-06-15', 120000),
(4, 3, '2023-09-10', 70000),
(5, 4, '2024-03-01', 200000);

-- ======================
-- ADVANCED PRACTICE QUESTIONS (2 Years Experience)
-- ======================

-- 1. Find total hours worked by each employee across all projects.
-- 2. List projects with total assigned employees count.
-- 3. Find employees who worked on more than one project.
-- 4. Get project-wise total payment received vs budget difference.
-- 5. Find managers with number of direct reportees.
-- 6. Identify employees who never got any assignment.
-- 7. Find top 2 highest paid employees under each manager.
-- 8. Calculate cumulative payments received per project ordered by payment_date.
-- 9. Find projects where total hours worked exceeded 300 hours.
-- 10. Get employee contribution percentage (hours worked / total project hours).
-- 11. Find gap between consecutive assignments per employee.
-- 12. Retrieve latest assignment per employee.
-- 13. Rank projects based on total payments received.
-- 14. Find employees whose salary is above their manager’s salary.
-- 15. Generate project utilization report: total_hours, avg_hours_per_employee.
-- 16. Find overlapping project durations (self join on projects).
-- 17. Detect employees assigned to projects after project end_date (data anomaly).
-- 18. Calculate rolling 2-payment sum per project ordered by date.
-- 19. Identify most expensive project based on payments vs budget overrun.
-- 20. Create a pivot-style summary: role vs total hours worked using CASE.
