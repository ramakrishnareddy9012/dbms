-- Normalized Queries
sql
-- Retrieve all students and their majors
SELECT StudentName, Major FROM Students;

-- List courses with number of credits
SELECT CourseName, Credits FROM Courses;

-- Count students per course
SELECT C.CourseName, COUNT(E.StudentID) AS Enrolled
FROM Courses C LEFT JOIN Enrollments E ON C.CourseID=E.CourseID
GROUP BY C.CourseName;

-- Students enrolled after a certain date
SELECT S.StudentName
FROM Students S
JOIN Enrollments E ON S.StudentID=E.StudentID
WHERE EnrollmentDate > '2024-01-01';
