--Inner Join, Equi Join, and Outer Join--

SELECT Students.StudentName, Courses.CourseName
FROM Students
INNER JOIN Enrollments ON Students.StudentID=Enrollments.StudentID
INNER JOIN Courses ON Enrollments.CourseID=Courses.CourseID;
Equi Join

SELECT Students.StudentName, Courses.CourseName
FROM Students, Enrollments, Courses
WHERE Students.StudentID=Enrollments.StudentID
AND Enrollments.CourseID=Courses.CourseID;
Outer Join

sql
SELECT Students.StudentName, Courses.CourseName
FROM Students
LEFT JOIN Enrollments ON Students.StudentID=Enrollments.StudentID
LEFT JOIN Courses ON Enrollments.CourseID=Courses.CourseID;
