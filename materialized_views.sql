-- Creating and Querying Materialized Views
sql
CREATE MATERIALIZED VIEW Materialized_StudentCourses AS
SELECT S.StudentName, C.CourseName, C.Credits
FROM Students S
JOIN Enrollments E ON S.StudentID=E.StudentID
JOIN Courses C ON E.CourseID=C.CourseID;
Refreshing:

sql
REFRESH MATERIALIZED VIEW Materialized_StudentCourses;
