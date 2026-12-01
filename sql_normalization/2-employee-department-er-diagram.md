# Task 2 — Employee and Department ER Diagram

```mermaid
erDiagram
    DEPARTMENTS {
        INTEGER department_id PK
        TEXT department_name
        TEXT department_location
        TEXT department_manager_email
    }

    EMPLOYEES {
        INTEGER employee_id PK
        TEXT employee_name
        TEXT employee_email
        INTEGER department_id FK
    }

    DEPARTMENTS ||--o{ EMPLOYEES : employs
```
