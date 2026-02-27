-- 5.3. How to Insert and Update Indexes
-- INSERT: Inserts a new row and automatically updates all indexes
INSERT INTO employees (first_name, last_name, dept, salary, hired_date)
VALUES ('Frank', 'Kumar', 'R&D', 78000, '2024-07-01');

-- UPDATE: Updating a non-indexed column (minimal impact)
UPDATE employees SET salary = salary + 2000 WHERE last_name = 'Sharma';

-- UPDATE: Updating an indexed column (index entries are updated)
UPDATE employees SET last_name = 'Sharma-Old' WHERE emp_id = 2;
