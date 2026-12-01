# Task 2: Remove a Transitive Dependency from an Employee Table

## Overview

This task redesigns the original `employees_departments` table to eliminate a transitive dependency and achieve Third Normal Form (3NF).

The original table combined employee and department attributes, causing department information to be repeated across multiple employee records.

## 1. Original Dataset

The original table contained:

- employee_id
- employee_name
- employee_email
- department_id
- department_name
- department_location
- department_manager_email

Dataset inventory:

- 6 employees
- 3 departments

## 2. Functional Dependencies

The identified functional dependencies are:

- employee_id → employee_name, employee_email, department_id
- department_id → department_name, department_location, department_manager_email

This creates a transitive dependency:

employee_id → department_id → department attributes

Department attributes depend on department_id rather than directly on employee_id.

## 3. Identified Database Anomalies

### Update Anomaly

The HR department (department_id 20) originally had two employees.

Changing its location from London to Berlin required updating multiple employee records in the original table.

The experiment demonstrated unnecessary duplication of department information.

### Insert Anomaly

The original structure tied department information to employee records, making it difficult to maintain department information independently of employees.

### Delete Anomaly

Deleting an employee record could also remove department information if that employee was the last employee associated with the department.

## 4. Normalized Database Design

The redesigned database contains two tables.

### departments

- department_id (Primary Key)
- department_name
- department_location
- department_manager_email

### employees

- employee_id (Primary Key)
- employee_name
- employee_email (Unique)
- department_id (Foreign Key)

The relationship is one-to-many: one department can have multiple employees.

## 5. Normalization Decisions

- Department attributes are stored exclusively in the departments table.
- Employee information is maintained independently.
- The employees table references departments through department_id.
- Department information is no longer duplicated across employee records.
- Primary and foreign key constraints maintain referential integrity.
- The separation eliminates the transitive dependency identified in the original structure.

## 6. Entity Relationship Diagram

See `2-employee-department-er-diagram.md`.

The diagram represents the one-to-many relationship between departments and employees.

## 7. Validation Results

| Table | Records |
|---|---:|
| Departments | 3 |
| Employees | 6 |

Additional validation:

- Foreign key check: no violations.
- Original records missing: 0.
- Extra normalized records: 0.
- HR location update: one department record updated.
- JOIN reconstruction reflected the updated location for both HR employees.
- Employee deletion: department information remained intact.
- UPDATE and DELETE experiments were rolled back.

## 8. Files

- `2-normalized-schema.sql` — Creates the normalized database schema.
- `2-populate-data.sql` — Populates the normalized tables.
- `2-employee-department-er-diagram.md` — Mermaid ER diagram.
- `task_data.db` — Original working dataset.
- `task2_normalized.db` — Normalized database.

## Conclusion

The redesigned structure separates employee and department responsibilities.

It eliminates the transitive dependency, reduces redundancy, and allows department information to be maintained independently of employee records.
