-- Task 3: Populate normalized conference database

PRAGMA foreign_keys = ON;

ATTACH DATABASE 'task_data.db' AS source;

BEGIN TRANSACTION;

-- Companies
INSERT INTO companies (company_name)
SELECT DISTINCT company_name
FROM source.conference_registrations_flat
ORDER BY company_name;

-- Attendees
INSERT INTO attendees (
    attendee_id,
    attendee_name,
    attendee_email,
    company_id
)
SELECT DISTINCT
    a.attendee_id,
    a.attendee_name,
    a.attendee_email,
    c.company_id
FROM source.conference_registrations_flat AS a
JOIN companies AS c
    ON a.company_name = c.company_name;

-- Speakers
INSERT INTO speakers (
    speaker_name,
    speaker_email
)
SELECT DISTINCT
    speaker_name,
    speaker_email
FROM source.conference_registrations_flat
ORDER BY speaker_email;

-- Sessions
INSERT INTO sessions (
    session_id,
    session_title,
    track_name,
    room_name,
    speaker_id
)
SELECT DISTINCT
    s.session_id,
    s.session_title,
    s.track_name,
    s.room_name,
    p.speaker_id
FROM source.conference_registrations_flat AS s
JOIN speakers AS p
    ON s.speaker_email = p.speaker_email;

-- Registrations
INSERT INTO registrations (
    attendee_id,
    session_id
)
SELECT DISTINCT
    attendee_id,
    session_id
FROM source.conference_registrations_flat;

COMMIT;

DETACH DATABASE source;
