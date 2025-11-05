-- Nested Queries
sql
SELECT StudentName
FROM Students
WHERE StudentID IN (
  SELECT StudentID FROM Enrollments WHERE CourseID IN (
    SELECT CourseID FROM Courses WHERE Credits > 3
  )
);
