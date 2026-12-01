# Task 3: Normalize a Conference Registration System

## Overview

This task redesigns the original `conference_registrations_flat` table into a normalized relational database targeting Third Normal Form (3NF).

The original table combined attendee, company, session, and speaker information, resulting in duplicated data and update, insertion, and deletion anomalies.

## 1. Original Dataset

The original table contained:

- attendee_id
- attendee_name
- attendee_email
- company_name
- session_id
- session_title
- track_name
- room_name
- speaker_name
- speaker_email

Dataset inventory:

- 8 registration records
- 6 unique attendees
- 3 companies
- 4 sessions
- 3 speakers

## 2. Functional Dependencies

The identified functional dependencies are:

- attendee_id → attendee_name, attendee_email, company_name
- session_id → session_title, track_name, room_name, speaker_name, speaker_email
- speaker_email → speaker_name
- (attendee_id, session_id) → registration

These dependencies informed the separation of entities and relationships.

## 3. Identified Database Anomalies

### Update Anomaly

Dr. Smith's email appeared repeatedly across registration records associated with multiple sessions.

Updating the speaker's email in the original table required modifying multiple records.

In the normalized design, the speaker's email is stored once in the speakers table.

### Insert Anomaly

The original flat structure allowed a session to be inserted only by creating a registration record with missing attendee information.

The normalized design allows sessions to exist independently of registrations.

### Delete Anomaly

Deleting the last registration associated with session S301 also removed the only stored occurrence of its session and speaker information in the original table.

The normalized design preserves session information independently of registration records.

## 4. Normalized Database Design

The redesigned database contains five tables.

### companies
- company_id (Primary Key)
- company_name (Unique)

### attendees
- attendee_id (Primary Key)
- attendee_name
- attendee_email (Unique)
- company_id (Foreign Key)

### speakers
- speaker_id (Primary Key)
- speaker_name
- speaker_email (Unique)

### sessions
- session_id (Primary Key)
- session_title
- track_name
- room_name
- speaker_id (Foreign Key)

### registrations
- attendee_id (Composite Primary Key, Foreign Key)
- session_id (Composite Primary Key, Foreign Key)

The registrations table acts as a junction table representing the many-to-many relationship between attendees and sessions.

Companies and speakers are maintained independently of registration records.

## 5. Normalization Decisions

The design separates each entity into a table with a clear responsibility.

- Company information is stored once.
- Attendee information is stored once.
- Speaker information is stored once.
- Session information is independent of registrations.
- Registration relationships are represented separately.

Composite primary keys prevent duplicate attendee-session registrations.

Unique constraints prevent duplicate company names and email addresses.

Foreign key constraints enforce referential integrity.

## 6. Entity Relationship Diagram

See `3-conference-er-diagram.md`.

## 7. Validation Results

| Table | Records |
|---|---:|
| Companies | 3 |
| Attendees | 6 |
| Speakers | 3 |
| Sessions | 4 |
| Registrations | 8 |

Additional validation:

- Foreign key check: no violations.
- Original records missing: 0.
- Extra normalized records: 0.
- Speaker email update: one speaker record updated.
- Both Dr. Smith sessions reflected the updated email.
- New session S501 inserted without an attendee registration.
- Session S301 remained after its registration was deleted.
- All experimental UPDATE, INSERT, and DELETE operations were rolled back.

## 8. Files

- `3-normalized-schema.sql` — Creates the normalized database schema.
- `3-populate-data.sql` — Populates the normalized tables.
- `3-conference-er-diagram.md` — Mermaid ER diagram.
- `task_data.db` — Original working dataset.
- `task3_normalized.db` — Normalized database.

## Conclusion

The redesigned structure separates companies, attendees, speakers, sessions, and registrations into independent relational structures.

It reduces redundancy, eliminates the demonstrated anomalies, preserves all original registration records, and enforces referential integrity through primary and foreign key constraints.
