-- Instructor Schema Implementation
sql
CREATE TABLE Instructors (
  InstructorID INT PRIMARY KEY,
  InstructorName VARCHAR(50),
  Phone VARCHAR(15)
);

CREATE TABLE Course_Instructors (
  CourseID INT REFERENCES Courses(CourseID),
  InstructorID INT REFERENCES Instructors(InstructorID)
);

INSERT INTO Instructors VALUES
(1,'Dr. Shah','9876543210'),
(2,'Prof. Meera','9123456789');
INSERT INTO Course_Instructors VALUES (10,1),(12,1),(14,2);
Queries
sql
SELECT I.InstructorName, COUNT(CI.CourseID) AS CoursesTaught
FROM Instructors I
JOIN Course_Instructors CI ON I.InstructorID=CI.InstructorID
GROUP BY I.InstructorName;

SELECT CourseName FROM Courses WHERE Credits > 3;

SELECT C.CourseName, I.InstructorName
FROM Courses C
JOIN Course_Instructors CI ON C.CourseID=CI.CourseID
JOIN Instructors I ON CI.InstructorID=I.InstructorID;

SELECT I.InstructorName
FROM Instructors I
JOIN Course_Instructors CI ON I.InstructorID=CI.InstructorID
JOIN Courses C ON CI.CourseID=C.CourseID
WHERE C.CourseName='Introduction to Programming';