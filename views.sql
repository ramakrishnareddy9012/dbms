-- Creating and Querying Views
sql
CREATE VIEW StudentCourses AS
SELECT S.StudentName, C.CourseName, C.Credits
FROM Students S
JOIN Enrollments E ON S.StudentID=E.StudentID
JOIN Courses C ON E.CourseID=C.CourseID;

SELECT * FROM StudentCourses;
