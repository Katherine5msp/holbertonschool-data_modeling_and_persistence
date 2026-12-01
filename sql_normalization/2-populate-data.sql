-- Task 2: Populate employee and department database

PRAGMA foreign_keys = ON;
ATTACH DATABASE 'task_data.db' AS source;

BEGIN TRANSACTION;

INSERT INTO departments
SELECT DISTINCT
    department_id,
    department_name,
    department_location,
    department_manager_email
FROM source.employees_departments;

INSERT INTO employees
SELECT DISTINCT
    employee_id,
    employee_name,
    employee_email,
    department_id
FROM source.employees_departments;

COMMIT;
DETACH DATABASE source;
