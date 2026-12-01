# Task 0 — Academic Database ER Diagram

```mermaid
erDiagram
    STUDENTS {
        INTEGER student_id PK
        TEXT student_name
        TEXT student_email
    }

    INSTRUCTORS {
        INTEGER instructor_id PK
        TEXT instructor_name
        TEXT instructor_email
    }

    COURSES {
        TEXT course_id PK
        TEXT course_name
        INTEGER instructor_id FK
    }

    ENROLLMENTS {
        INTEGER student_id PK, FK
        TEXT course_id PK, FK
    }

    STUDENTS ||--o{ ENROLLMENTS : registers
    COURSES ||--o{ ENROLLMENTS : contains
    INSTRUCTORS ||--o{ COURSES : teaches





```
