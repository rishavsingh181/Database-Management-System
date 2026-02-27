-- 5.1. How to Create a Primary, Secondary Index
-- Create a database and sample table 'employees' with a primary key
CREATE TABLE employees (
    emp_id INT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept VARCHAR(50),
    salary INT,
    hired_date DATE,
    PRIMARY KEY (emp_id)
) ENGINE=InnoDB;

-- Creating a secondary index on a single column
CREATE INDEX idx_lastname ON employees (last_name);

-- Creating a composite secondary index on multiple columns
CREATE INDEX idx_dept_salary ON employees (dept, salary);

-- To list all indexes on the table
SHOW INDEX FROM employees;
