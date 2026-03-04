

--- List all students with the courses they are enrolled in
SELECT 
    s.student_id,
    s.student_name,
    c.course_name,
    e.semester
FROM student s
JOIN enrollment e ON s.student_id = e.student_id
JOIN course c ON e.course_id = c.course_id;

---Show all courses with their instructors
SELECT 
    c.course_id,
    c.course_name,
    i.instructor_name
FROM course c
JOIN instructor i ON c.instructor_id = i.instructor_id;

--- Count students enrolled in each course
SELECT 
    c.course_name,
    COUNT(e.student_id) AS total_students
FROM course c
LEFT JOIN enrollment e ON c.course_id = e.course_id
GROUP BY c.course_name;

---List students enrolled in a specific semester
SELECT 
    s.student_name,
    c.course_name,
    e.semester
FROM enrollment e
JOIN student s ON e.student_id = s.student_id
JOIN course c ON e.course_id = c.course_id
WHERE e.semester = 'Fall 2025';

---Find courses offered by each department
SELECT 
    d.department_name,
    c.course_name
FROM department d
JOIN course c ON d.department_id = c.department_id;

---Show classroom assigned for each course
SELECT 
    c.course_name,
    cl.building,
    cl.room_number
FROM course c
JOIN classroom cl ON c.classroom_id = cl.classroom_id;

---Find students taking more than one course
SELECT 
    s.student_name,
    COUNT(e.course_id) AS number_of_courses
FROM student s
JOIN enrollment e ON s.student_id = e.student_id
GROUP BY s.student_name
HAVING COUNT(e.course_id) > 1;

---List instructors and the number of courses they teach
SELECT 
    i.instructor_name,
    COUNT(c.course_id) AS courses_taught
FROM instructor i
LEFT JOIN course c ON i.instructor_id = c.instructor_id
GROUP BY i.instructor_name;

---Find courses that currently have no students enrolled
SELECT 
    c.course_name
FROM course c
LEFT JOIN enrollment e ON c.course_id = e.course_id
WHERE e.student_id IS NULL;

---Show complete student schedule
SELECT 
    s.student_name,
    c.course_name,
    i.instructor_name,
    cl.building,
    cl.room_number,
    e.semester
FROM enrollment e
JOIN student s ON e.student_id = s.student_id
JOIN course c ON e.course_id = c.course_id
JOIN instructor i ON c.instructor_id = i.instructor_id
JOIN classroom cl ON c.classroom_id = cl.classroom_id
ORDER BY s.student_name;