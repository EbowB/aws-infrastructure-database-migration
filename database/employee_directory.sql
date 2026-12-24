-- Simulated employee directory migration dump
-- Synthetic test data only. Import into a test/migration target.
-- This script drops and recreates the employee_directory tables.

CREATE DATABASE IF NOT EXISTS employee_directory
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE employee_directory;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE departments (
    department_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL,
    PRIMARY KEY (department_id),
    UNIQUE KEY uq_department_name (department_name)
) ENGINE=InnoDB;

CREATE TABLE employees (
    employee_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    first_name VARCHAR(60) NOT NULL,
    last_name VARCHAR(60) NOT NULL,
    email VARCHAR(150) NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    department_id INT UNSIGNED NOT NULL,
    employment_status ENUM('Active', 'On Leave', 'Inactive') NOT NULL DEFAULT 'Active',
    hire_date DATE NOT NULL,
    PRIMARY KEY (employee_id),
    UNIQUE KEY uq_employee_email (email),
    KEY idx_employee_department (department_id),
    KEY idx_employee_status (employment_status),
    CONSTRAINT fk_employee_department
      FOREIGN KEY (department_id) REFERENCES departments(department_id)
) ENGINE=InnoDB;

INSERT INTO departments (department_id, department_name) VALUES
(1, 'Engineering'),
(2, 'Human Resources'),
(3, 'Finance'),
(4, 'Operations'),
(5, 'Information Technology');

INSERT INTO employees
(employee_id, first_name, last_name, email, job_title, department_id, employment_status, hire_date)
VALUES
(1001, 'Ava', 'Bennett', 'ava.bennett@example.test', 'Cloud Engineer', 1, 'Active', '2021-04-12'),
(1002, 'Noah', 'Carter', 'noah.carter@example.test', 'Software Developer', 1, 'Active', '2022-01-17'),
(1003, 'Mia', 'Collins', 'mia.collins@example.test', 'QA Analyst', 1, 'Active', '2023-06-05'),
(1004, 'Ethan', 'Brooks', 'ethan.brooks@example.test', 'HR Coordinator', 2, 'Active', '2020-09-21'),
(1005, 'Sophia', 'Reed', 'sophia.reed@example.test', 'Recruiter', 2, 'On Leave', '2022-11-14'),
(1006, 'Liam', 'Foster', 'liam.foster@example.test', 'Financial Analyst', 3, 'Active', '2021-02-08'),
(1007, 'Isabella', 'Gray', 'isabella.gray@example.test', 'Accountant', 3, 'Active', '2019-07-29'),
(1008, 'Lucas', 'Hayes', 'lucas.hayes@example.test', 'Operations Manager', 4, 'Active', '2018-03-19'),
(1009, 'Amelia', 'Price', 'amelia.price@example.test', 'Logistics Specialist', 4, 'Inactive', '2020-12-01'),
(1010, 'Mason', 'Ward', 'mason.ward@example.test', 'Linux Administrator', 5, 'Active', '2021-08-16'),
(1011, 'Harper', 'Ross', 'harper.ross@example.test', 'Database Administrator', 5, 'Active', '2022-05-23'),
(1012, 'James', 'Perry', 'james.perry@example.test', 'IT Support Engineer', 5, 'Active', '2024-02-12');

-- Validation queries:
-- SELECT COUNT(*) FROM employee_directory.employees;   -- Expected: 12
-- SELECT COUNT(*) FROM employee_directory.departments; -- Expected: 5
-- SELECT e.first_name, e.last_name, e.job_title, d.department_name
-- FROM employee_directory.employees e
-- JOIN employee_directory.departments d
--   ON e.department_id = d.department_id
-- WHERE e.employment_status = 'Active'
-- ORDER BY e.last_name;
