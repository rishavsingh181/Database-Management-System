-- 5.4. How to Delete Data and Impact on Indexes
-- DELETE: Deletes a row and automatically removes its index entries
DELETE FROM employees WHERE emp_id = 4;

-- Dropping a secondary index
DROP INDEX idx_lastname ON employees;

-- Recreating a secondary index
CREATE INDEX idx_lastname ON employees (last_name);

-- Rebuilding all indexes on a MySQL table
ALTER TABLE employees ENGINE=InnoDB;
