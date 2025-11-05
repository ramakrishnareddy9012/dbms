-- Group By and Having Clause
sql
SELECT Major, COUNT(*) AS TotalStudents
FROM Students
GROUP BY Major
HAVING COUNT(*) >= 1;
