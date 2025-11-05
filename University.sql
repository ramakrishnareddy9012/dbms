--Implementing a University Database System--

CREATE TABLE Students (
  StudentID INT PRIMARY KEY,
  StudentName VARCHAR(50),
  Major VARCHAR(30)
);

CREATE TABLE Courses (
  CourseID INT PRIMARY KEY,
  CourseName VARCHAR(50),
  Credits INT
);

CREATE TABLE Enrollments (
  StudentID INT REFERENCES Students(StudentID),
  CourseID INT REFERENCES Courses(CourseID),
  EnrollmentDate DATE
);

INSERT INTO Students VALUES
(1,'Amit','Computer Science'),
(2,'Sneha','Math'),
(3,'Ravi','Physics'),
(4,'Anita','Chemistry'),
(5,'Bala','Computer Science');

INSERT INTO Courses VALUES
(10,'DBMS',4),
(11,'Mathematics',3),
(12,'Data Structures',4),
(13,'Biochemistry',3),
(14,'Machine Learning',5);

INSERT INTO Enrollments VALUES
(1,10,'2024-12-12'),
(2,11,'2025-02-12'),
(3,12,'2025-05-03'),
(4,13,'2025-07-18'),
(1,14,'2025-09-22');
