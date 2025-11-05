-- TCL Commands — Commit, Rollback, Savepoint
sql
START TRANSACTION;
INSERT INTO Students VALUES (7,'Divya','AI');
SAVEPOINT S1;
UPDATE Students SET Major='CSE' WHERE StudentID=7;
ROLLBACK TO S1;
COMMIT;
