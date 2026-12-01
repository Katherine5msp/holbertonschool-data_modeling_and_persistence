-- Task 0: Populate academic database

PRAGMA foreign_keys = ON;
ATTACH DATABASE 'task_data.db' AS source;

BEGIN TRANSACTION;

INSERT INTO students
SELECT DISTINCT student_id, student_name, student_email
FROM source.student_courses;

INSERT INTO instructors (instructor_name, instructor_email)
SELECT DISTINCT instructor_name, instructor_email
FROM source.student_courses;

INSERT INTO courses (course_id, course_name, instructor_id)
SELECT DISTINCT s.course_id, s.course_name, i.instructor_id
FROM source.student_courses s
JOIN instructors i
    ON s.instructor_email = i.instructor_email;

INSERT INTO enrollments (student_id, course_id)
SELECT DISTINCT student_id, course_id
FROM source.student_courses;

COMMIT;
DETACH DATABASE source;
