-- Task 3: Normalized Conference Registration System
-- Target: Third Normal Form (3NF)

PRAGMA foreign_keys = ON;

CREATE TABLE companies (
    company_id INTEGER PRIMARY KEY AUTOINCREMENT,
    company_name TEXT NOT NULL UNIQUE
);

CREATE TABLE attendees (
    attendee_id INTEGER PRIMARY KEY,
    attendee_name TEXT NOT NULL,
    attendee_email TEXT NOT NULL UNIQUE,
    company_id INTEGER NOT NULL,
    FOREIGN KEY (company_id)
        REFERENCES companies(company_id)
);

CREATE TABLE speakers (
    speaker_id INTEGER PRIMARY KEY AUTOINCREMENT,
    speaker_name TEXT NOT NULL,
    speaker_email TEXT NOT NULL UNIQUE
);

CREATE TABLE sessions (
    session_id TEXT PRIMARY KEY,
    session_title TEXT NOT NULL,
    track_name TEXT NOT NULL,
    room_name TEXT NOT NULL,
    speaker_id INTEGER NOT NULL,
    FOREIGN KEY (speaker_id)
        REFERENCES speakers(speaker_id)
);

CREATE TABLE registrations (
    attendee_id INTEGER NOT NULL,
    session_id TEXT NOT NULL,
    PRIMARY KEY (attendee_id, session_id),
    FOREIGN KEY (attendee_id)
        REFERENCES attendees(attendee_id),
    FOREIGN KEY (session_id)
        REFERENCES sessions(session_id)
);
