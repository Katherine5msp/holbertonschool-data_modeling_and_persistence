# Task 3 — Conference Registration ER Diagram

```mermaid
erDiagram
    COMPANIES {
        INTEGER company_id PK
        TEXT company_name
    }

    ATTENDEES {
        INTEGER attendee_id PK
        TEXT attendee_name
        TEXT attendee_email
        INTEGER company_id FK
    }

    SPEAKERS {
        INTEGER speaker_id PK
        TEXT speaker_name
        TEXT speaker_email
    }

    SESSIONS {
        TEXT session_id PK
        TEXT session_title
        TEXT track_name
        TEXT room_name
        INTEGER speaker_id FK
    }

    REGISTRATIONS {
        INTEGER attendee_id PK, FK
        TEXT session_id PK, FK
    }

    COMPANIES ||--o{ ATTENDEES : employs
    ATTENDEES ||--o{ REGISTRATIONS : makes
    SESSIONS ||--o{ REGISTRATIONS : receives
    SPEAKERS ||--o{ SESSIONS : presents

```
