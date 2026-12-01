# Task 0: Diagnose and Normalize a Broken Academic Schema

## Overview

This task redesigns the original `student_courses` table into a normalized relational database targeting Third Normal Form (3NF).

The original table combined student, course, instructor, and enrollment information in a single structure, creating unnecessary data redundancy and database anomalies.

## 1. Original Schema

The original table contained:

- student_id
- student_name
- student_email
- course_id
- course_name
- instructor_name
- instructor_email

Dataset inventory:
- 8 enrollment records
- 6 unique students
- 4 unique courses
- 3 unique instructors

## 2. Identified Database Anomalies

### Update Anomaly

Dr. Smith's email appeared in multiple records. Updating only the records associated with C101 resulted in inconsistent instructor information.

### Insert Anomaly

A new course could be inserted only by creating a row with NULL student information. This demonstrated that course and enrollment responsibilities were mixed.

### Delete Anomaly

Deleting the only enrollment associated with C103 also removed the only stored occurrence of its course and instructor information.

## 3. Functional Dependencies

The identified functional dependencies are:

- student_id → student_name, student_email
- course_id → course_name, instructor_name, instructor_email
- instructor_email → instructor_name

These dependencies demonstrate that student attributes depend on student_id, while course and instructor information depend on course_id and instructor_email.

The instructor dependency also contributes to the transitive dependency addressed by the normalized design.

## 4. Normalized Database Design

The redesigned database contains four tables:

### students
- student_id (Primary Key)
- student_name
- student_email (Unique)

### instructors
- instructor_id (Primary Key)
- instructor_name
- instructor_email (Unique)

### courses
- course_id (Primary Key)
- course_name
- instructor_id (Foreign Key)

### enrollments
- student_id (Composite Primary Key, Foreign Key)
- course_id (Composite Primary Key, Foreign Key)

The enrollments table acts as a junction table representing the many-to-many relationship between students and courses.

## 5. Normalization Decisions

- Student information is stored once.
- Instructor information is stored once.
- Course information is stored independently of enrollment.
- Enrollment relationships are represented separately.
- Composite primary keys prevent duplicate student-course combinations.
- Foreign key constraints enforce referential integrity.

## 6. Entity Relationship Diagram

See `task0-er-diagram.md`.

## 7. Validation Results

| Table | Records |
|---|---:|
| Students | 6 |
| Instructors | 3 |
| Courses | 4 |
| Enrollments | 8 |

Additional validation:

- Foreign key integrity checks: no violations.
- Original records missing: 0.
- Extra normalized records: 0.
- Duplicate enrollment test: rejected.
- Invalid student reference: rejected.
- Invalid course reference: rejected.
- Instructor email update: one record updated.
- Enrollment deletion: course information preserved.
- UPDATE and DELETE experiments were rolled back.

## 8. Files

- `0-normalized-schema.sql` — Creates the normalized database schema.
- `0-populate-data.sql` — Transfers original records into normalized tables.
- `task0-er-diagram.md` — Mermaid ER diagram.
- `task_data.db` — Original working dataset.
- `task0_normalized.db` — Normalized database.

## Conclusion

The redesign separates students, instructors, courses, and enrollments into independent relational structures.

It reduces redundancy, eliminates the demonstrated anomalies, preserves the original enrollment relationships, and enforces referential integrity through primary and foreign key constraints.
