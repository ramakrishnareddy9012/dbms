-- Natural Join and Cross Join
Natural Join

sql
SELECT * FROM Students NATURAL JOIN Enrollments;
Cross Join

sql
SELECT S.StudentName, C.CourseName
FROM Students S CROSS JOIN Courses C;
