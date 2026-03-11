TABLE STUDENT (
    Student NUMBER PRIMARY KEY,
    StudentNick VARCHAR2(50)
);

INSERT INTO STUDENT VALUES (1, 'Alice');
INSERT INTO STUDENT VALUES (2, 'Bob');
COMMIT;

SELECT * FROM STUDENT;

CREATE SEQUENCE STUDENT_SEQ INCREMENT BY 1 START WITH 1;

INSERT INTO STUDENT values (STUDENT_SEQ.nextval, 'John');
SELECT * FROM STUDENT;

CREATE TABLE STUDENTPHONE (
    StudentID NUMBER,
    PhoneNumber VARCHAR2(20),
    PhoneType VARCHAR2(1),
    PRIMARY KEY (StudentID, PhoneNumber)
);

INSERT INTO STUDENTPHONE VALUES (1, '+1 123-456-7890','W');
INSERT INTO StudentPhone VALUES (1, '555-1234', 'H');
INSERT INTO StudentPhone VALUES (1, '555-5678', 'C');
INSERT INTO StudentPhone VALUES (2, '555-9999', 'W');
INSERT INTO StudentPhone VALUES (3, '555-0000', 'H');

COMMIT;
SELECT * FROM STUDENTPHONE;
SELECT * FROM STUDENT;

--without foreign keys, we could do things such as 
-- Insert a phone for student 999 who doesnt exist in the student table
--INSERT INTO StudentPhone VALUES (999, '555-0000', 'H');--
INSERT INTO StudentPhone VALUES (12345, '3', 'H');
SELECT * FROM STUDENTPHONE;

DROP TABLE STUDENTPHONE;
--recreate studentphone with all constraints 
SELECT * FROM Student;
CREATE TABLE StudentPhone (
    StudentID NUMBER,
    PhoneNumber VARCHAR2(20),
    PhoneType VARCHAR2(10),
    PRIMARY KEY (StudentID, PhoneNumber),
    FOREIGN KEY (StudentID) REFERENCES Student(STUDENT) ON DELETE CASCADE,
    CHECK (PhoneType IN ('Work', 'Home', 'Cell'))
);
SELECT * FROM STUDENTPHONE;
--student paretns of studentphone on the key of studentID

--Insert some valid phone records first
INSERT INTO StudentPhone VALUES (1, '555-1234', 'Home');
INSERT INTO StudentPhone VALUES (1, '555-5678', 'Cell');
INSERT INTO StudentPhone VALUES (2, '555-9999', 'Work');
COMMIT;

SELECT * FROM StudentPhone;

--TEST 1: Check Constraint try invalid PhoneType (should FAIL)
INSERT INTO StudentPhone VALUES (1, '555-1111', 'Office');
--expected: ERROR - check constraint violated

-- TEST 3: Foreign Key - Try non-existent student (should FAIL)
INSERT INTO StudentPhone VALUES (999, '555-0000', 'Home');
--Expected: ERROR - parent key not found
--cause received - a foreign key value has no matching primary key value

--TEST 4:Cascade Delete - Delete a student and watch phones auto-delete
-- First, see what phone records exist for student 1
SELECT * FROM StudentPhone WHERE STUDENTID = 1;

-- Delete student 1
DELETE FROM Student WHERE STUDENT = 1;

-- Check - student 1's phones should be gone!
SELECT * FROM Student;
SELECT * FROM StudentPhone;
-- Student 1 phone number now gone


--alter table is for when requirements change 
--after the database is already in use
ALTER TABLE Student ADD (Email VARCHAR2(100));
DESC Student;
SELECT * FROM Student;

--attempt to alter 2
ALTER TABLE Student ADD (EnrollmentDate DATE DEFAULT SYSDATE);
DESC Student;
SELECT * FROM Student;
--alter 3rd attempt, number with 3 total digits, 2 after the decimal
ALTER TABLE Student ADD (GPA NUMBER(3,2));
DESC Student;
UPDATE Student SET GPA = 3.85 WHERE STUDENT = 2;
COMMIT;
SELECT * FROM Student;
