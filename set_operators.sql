--Set Operations — Union, Intersection, Set Difference
sql
-- Union
SELECT StudentName FROM Students WHERE Major='Computer Science'
UNION
SELECT StudentName FROM Students WHERE Major='Math';

-- Intersection
SELECT StudentName FROM Students WHERE Major='Computer Science'
INTERSECT
SELECT StudentName FROM Students WHERE Major='Math';

-- Set Difference
SELECT StudentName FROM Students WHERE Major='Computer Science'
EXCEPT
SELECT StudentName FROM Students WHERE Major='Math';
