--Aggregate Operators
sql
SELECT COUNT(*) AS TotalStudents FROM Students;
SELECT AVG(Credits) AS AvgCredits FROM Courses;
SELECT Major, COUNT(*) AS CountByMajor FROM Students GROUP BY Major;
SELECT CourseID, COUNT(StudentID) AS EnrollmentCount FROM Enrollments GROUP BY CourseID HAVING COUNT(StudentID) > 1;
