DROP DATABASE sql_learn;

CREATE DATABASE sql_learn;

USE sql_learn;

CREATE TABLE emp(
id INT NOT NULL AUTO_INCREMENT,
ename VARCHAR(20),
address VARCHAR(30),
PRIMARY KEY(id)
);

DROP TABLE emp;

CREATE TABLE Student(
StudentID INT NOT NULL AUTO_INCREMENT,
FName VARCHAR(20),
LName VARCHAR(20),
Address VARCHAR(30),
City VARCHAR(15),
Marks INT,
PRIMARY KEY(StudentId)
);

-- populate the table
INSERT INTO Student (FName, LName, Address, City, Marks) VALUES
('John',    'Kamau',   'Ngong Road',        'Nairobi', 78),
('Mary',    'Achieng', 'Kisumu Central',    'Kisumu',  85),
('Peter',   'Mwangi',  'Thika Road',        'Thika',   67),
('Jane',    'Wanjiku', 'Westlands',         'Nairobi', 92),
('Daniel',  'Otieno',  'Milimani',          'Kisumu',  74),
('Faith',   'Njeri',   'Karatina Town',     'Karatina',88),
('Brian',   'Mutua',   'Machakos Junction', 'Machakos',61),
('Lucy',    'Atieno',  'Busia Road',        'Busia',   70),
('Samuel',  'Kiptoo',  'Kipchoge Street',   'Eldoret', 81),
('Grace',   'Chebet',  'Nandi Hills',       'Nandi',   90);



 -- Select statement
SELECT * FROM Student;

SELECT Fname, LName FROM Student;

-- Select student from city Nandi
SELECT FNAME
FROM Student
WHERE City = 'Nandi';

-- AND OPERATOR
SELECT * FROM student
WHERE Fname = 'Faith' AND Lname= 'Njeri';

-- OR OPERATOR
SELECT * FROM student
WHERE Fname = 'Faith' OR Lname= 'Mutua';

-- NOT OPERATOR
SELECT * FROM Student
WHERE not Fname = "John";

-- INSERT INTO
INSERT INTO Student(Fname, Lname, Address, City, Marks)
VALUES('Joshua', 'Karanja', 'Thika Road', 'Juja', 99);

SELECT * FROM Student;

-- AGGREGATE FUNCTIONS
-- COUNT
SELECT COUNT(StudentID)
FROM Student
WHERE Address = "Thika Road";

-- AVERAGE
SELECT AVG(Marks)
From Student;

SELECT * FROM Student;

-- SUM
SELECT SUM(Marks)
From Student;

-- MINIMUM
SELECT FName, LName, Marks
FROM Student
WHERE Marks = (SELECT MIN(Marks) FROM Student);

-- MAXIMUM
SELECT FName, LName, Marks
FROM Student
WHERE Marks = (SELECT MAX(Marks) FROM Student);

-- GROUP BY
SELECT COUNT(StudentID), City
FROM Student
Group By City;

USE sql_learn;

SELECT * FROM Student;

-- HAVING
SELECT FName, SUM(Marks)
FROM Student
GROUP BY FName
HAVING SUM(Marks) > 80;

-- ORDER BY
SELECT COUNT(StudentID), city
FROM Student
GROUP BY City
ORDER BY City DESC;

-- NULL VALUES
SELECT FName, LName
FROM Student
WHERE Marks IS NULL;

-- IS NOT NULL
SELECT FName, LName
FROM Student
WHERE Marks IS NOT NULL;

SELECT * FROM Student;

-- UPDATE
UPDATE Student
SET Fname = 'John',
Lname = 'Doe'
WHERE StudentID = 11;

SELECT * FROM Student;

-- DELETE
DELETE FROM Student
WHERE City= 'Juja';


USE sql_learn;

SELECT * FROM Student;

-- IN OPERATOR
SELECT StudentID, FName, LName
FROM Student
WHERE City IN ('Nairobi', 'Kisumu', 'Karatina', 'Machakos');

-- BETWEEN
SELECT StudentID, FName, LName, Marks FROM Student
WHERE Marks BETWEEN 70 AND 100;

-- ALLIASES IN SQL
-- COLUMN ALIAS
SELECT StudentID as Id
from Student;

-- TABLE ALIAS
SELECT S.Fname, S.Lname
FROM Student as S;

-- SQL OPERATORS
-- NOT IN
SELECT * FROM Student;
SELECT FName, City
FROM Student
WHERE CITY NOT IN ('Nairobi', 'Kisumu');

-- IN
SELECT FName, LName, City
FROM Student
WHERE City IN ('Thika', 'Busia', 'Juja');

-- COMPARISON >, =, <, >=
SELECT * FROM Student;
SELECT * FROM Student WHERE Marks = 78;

-- LIKE CONDITION
-- Cities starting with N
SELECT * FROM Student
WHERE City LIKE 'N%';

-- Cities ending with i
SELECT * FROM Student
WHERE City LIKE '%i';

-- Cities starting with N and ending with i
SELECT * FROM Student
WHERE City LIKE 'N%i';

-- Cities containing 'su'
SELECT * FROM Student
WHERE City LIKE '%su%';

-- Cities with exactly 4 characters
SELECT * FROM Student
WHERE City LIKE '____'; 

-- CASE EXPRESSION
SELECT * FROM Student WHERE Marks IS NULL;
SELECT * FROM Student WHERE Marks IS NOT NULL;

-- EXAMPLE
SELECT CASE City
WHEN "Nairobi" THEN "Capital City"
WHEN "Thika" THEN "Industrial Town"
WHEN "Kisumu" THEN "Lake-side Town"
ELSE City
END AS CityCategory
FROM Student;

-- NORMALIZATION IN SQL
-- TRIGGERS
SELECT * FROM Student;

SELECT * FROM Student WHERE StudentID = 13;

-- OPERATIONS USING TRIGGER
-- DROP (Removes trigger form database
DROP TRIGGER add_marks;

-- DISPLAY (Show triggers in the database)
SHOW TRIGGERS in sql_learn;

-- INSERT 
-- BEFORE INSERT TRIGGERS
SELECT * FROM Student;
CREATE TRIGGER add_marks
BEFORE INSERT
ON Student
FOR EACH ROW
SET new.marks = new.marks + 6;

INSERT INTO Student (StudentID, FName, LName, Address, City, Marks)
VALUES (12, 'Alice', 'Wambui', 'Moi Avenue', 'Nakuru', 75);

INSERT INTO Student (StudentID, FName, LName, Address, City, Marks)
VALUES (13, 'David', 'Kiplagat', 'Stadium Road', 'Eldoret', 68);
DROP TRIGGER add_marks;

-- AFTER INSERT TRIGGERS
-- Create Final_mark table
CREATE TABLE final_mark (
marks int
);

-- Create the trigger
CREATE TRIGGER total_mark
AFTER INSERT
ON student
FOR EACH ROW
INSERT INTO final_mark VALUES(new.marks);

-- Insert a new student
INSERT INTO Student VALUES 
(14, 'Alice', 'Mwai', 'Avenue', 'Thika', 85);

-- Check the Student table
SELECT * FROM Student WHERE StudentID = 14;


-- Check the Final_mark table
SELECT * FROM final_mark;

USE sql_learn;
SELECT * FROM Student;

-- JOINS
-- INNER JOIN
/*
This type of join returns those records which have matching values in both
tables. So. if you perform an INNER JOIN operation between the Employee table
and the Projects table, all the tuples which have matching values in both the
tables will be given as output.

Syntax:

SELECT Table1.Column1,Table1.Column2,Table2.Column1, ....
FROM Table1
INNER JOIN Table2
ON Table1.MatchingColumnName = Table2.MatchingColumnName;
*/
-- CREATE A COURSES TABLE
CREATE TABLE Courses (
	CourseID INT PRIMARY KEY,
    StudentID INT,
    CourseName VARCHAR(50),
    Grade VARCHAR(2)
    );

-- INSERT COURSES
INSERT INTO Courses VALUES
(101, 1, 'Mathematics', 'B+'),
(102, 1, 'English', 'A-'),
(103, 2, 'Biology', 'A'),
(104, 3, 'Chemistry', 'C+'),
(105, 4, 'Physics', 'A+'),
(106, 5, 'Mathematics', 'B'),
(107, 6, 'English', 'A'),
(108, 7, 'Biology', 'C'),
(109, 11, 'Physics', 'A+'),
(110, 11, 'Mathematics', 'A+');

SELECT * FROM Courses;

-- GET STUDENT NAMES WITH THEIR COURSES
SELECT Student.StudentID, Student.Fname, Student.LName, Courses.CourseName, Courses.Grade
FROM Student
INNER JOIN Courses
ON Student.StudentID = Courses.StudentID;

-- GET STUDENTS FROM NAIROBI WITH THEIR COURSES
SELECT Student.Fname, Student.LName, Student.City, Courses.CourseName, Courses.Grade
FROM Student
INNER JOIN Courses
ON Student.StudentID = Courses.StudentID
WHERE Student.CIty = 'Nairobi';

-- GET STUDENTS WITH GRADES A OR A+
SELECT Student.Fname, Student.Lname, Student.Marks, Courses.CourseName, Courses.Grade
FROM Student
INNER JOIN Courses
ON Student.StudentID = Courses.StudentID
WHERE Courses.Grade IN ('A', 'A+');

-- COUNT HOW MANY COURSES EACH STUDENT TAKES
SELECT Student.FName, Student.LName, COUNT(Courses.CourseID) AS TotalCourses
FROM Student
INNER JOIN Courses
ON Student.StudentID = Courses.StudentID
GROUP BY Student.StudentID, Student.Fname, Student.LName;

/*
LEFT JOIN

The LEFT JOIN or the LEFT OUTER JOIN returns all the records from the left table
and also those records which satisfy a condition from the right table. Also, for
the records having no matching values in the right table, the output or the
result-set will contain the NULL values.

Syntax:

SELECT Table1.Column1,Table1.Column2,Table2.Column1, ....
FROM Table1
LEFT JOIN Table2
ON Table1.MatchingColumnName = Table2.MatchingColumnName;
*/
USE sql_learn;
SELECT Student.StudentID, Student.Fname, Student.Lname, Student.City, Courses.CourseName,
Courses.Grade
FROM Student
LEFT JOIN Courses ON Student.StudentID = Courses.StudentID;

-- Example 2: Show All Students with Their Total Courses (Including Those Without Courses)
SELECT Student.StudentID, Student.Fname, Student.Lname, Student.Marks, COUNT(Courses.CourseID)
AS TotalCourses
FROM Student
LEFT JOIN Courses ON Student.StudentID = Courses.StudentID
GROUP BY Student.StudentID, Student.Fname, Student.Lname, Student.Marks
ORDER BY TotalCourses DESC;

-- Example 3: Find Students Without Any Courses
SELECT Student.StudentID, STudent.Fname, Student.Lname, Student.City
FROM Student
LEFT JOIN Courses ON Student.StudentID = Courses.StudentID
WHERE Courses.CourseID IS NULL;

-- Example 4: Find Students Without Any Courses
SELECT Student.Fname, Student.Lname, Student.Marks,
COALESCE(Courses.CourseName, "No Course") AS CourseName,
COALESCE(Courses.Grade, "-") AS Grade
FROM Student
LEFT JOIN Courses ON Student.StudentID = Courses.StudentID
ORDER BY Student.StudentID;

/*
RIGHT JOIN

The RIGHT JOIN or the RIGHT OUTER JOIN returns all the records from the right
table and also those records which satisfy a condition from the left table. Also,
for the records having no matching values in the left table, the output or the
result-set will contain the NULL values.

Syntax:

SELECT Table1.Column1,Table1.Column2,Table2.Column1, ....
FROM Table1
RIGHT JOIN Table2
ON Table1.MatchingColumnName = Table2.MatchingColumnName;
*/
SELECT Student.StudentID, Student.Fname, Student.Lname, Courses.CourseID, 
Courses.CourseName, Courses.Grade
FROM Student
RIGHT JOIN Courses ON Student.StudentID = Courses.StudentID;

/*
To See the Real Difference, Let's Add Courses WITHOUT Students
First, add a course with no StudentID:
*/
INSERT INTO Courses VALUES
(111, NULL, "History", "A"),
(112, NULL, "Geography", "B+");

SELECT * FROM Courses;
SELECT Student.StudentID, Student.Fname, Student.Lname, Courses.CourseID, 
Courses.CourseName, Courses.Grade
FROM Student
RIGHT JOIN Courses ON Student.StudentID = Courses.StudentID;

-- Example 1: Find All Courses (Even Those Without Students)
SELECT COALESCE(Student.Fname, "Unassigned") AS StudentName, Courses.CourseID,
Courses.CourseName, Courses.Grade
FROM Student
RIGHT JOIN Courses ON Student.StudentID = Courses.StudentID
ORDER BY Courses.CourseID;

 -- Example 2: Count Students Per Course
 SELECT Courses.CourseID, Courses.CourseName, COUNT(Student.StudentID) AS StudentCount
 FROM Student
 RIGHT JOIN Courses ON Student.StudentID = Courses.StudentID
 GROUP BY Courses.CourseID, Courses.CourseName;
 
-- Example 3: Find Courses with No Students Assigned
SELECT Courses.CourseID, Courses.CourseName, Courses.Grade
FROM Student
RIGHT JOIN Courses ON Student.StudentID = Courses.StudentID
WHERE Student.StudentID is NULL;

/* FULL JOIN

Full Join or the Full Outer Join returns all those records which either have a
match in the left(Table1) or the right(Table2) table.

Syntax:

SELECT Table1.Column1,Table1.Column2,Table2.Column1, ....
FROM Table1
FULL JOIN Table2
ON Table1.MatchingColumnName = Table2.MatchingColumnName;
*/
use sql_learn;
SELECT Student.StudentID, Student.Fname, Student.Lname, Courses.CourseID, Courses.CourseName,
Courses.Grade
FROM Student
LEFT JOIN Courses ON Student.StudentID = Courses.StudentID

UNION

SELECT Student.StudentID, Student.Fname, Student.Lname, Courses.CourseID, Courses.CourseName,
Courses.Grade
From Student
RIGHT JOIN Courses ON Student.StudentID = Courses.StudentID;

-- Example 1: Show All with Better Formatting
SELECT COALESCE(Student.StudentID, 'No Student') AS StudentID,
       COALESCE(Student.Fname, 'Unassigned') AS StudentName,
       COALESCE(Courses.CourseID, 'No Course') AS CourseID,
       COALESCE(Courses.CourseName, 'Unassigned') AS CourseName,
       COALESCE(Courses.Grade, '-') AS Grade
FROM Student
LEFT JOIN Courses ON Student.StudentID = Courses.StudentID

UNION

SELECT COALESCE(Student.StudentID, 'No Student') AS StudentID,
       COALESCE(Student.Fname, 'Unassigned') AS StudentName,
       COALESCE(Courses.CourseID, 'No Course') AS CourseID,
       COALESCE(Courses.CourseName, 'Unassigned') AS CourseName,
       COALESCE(Courses.Grade, '-') AS Grade
FROM Student
RIGHT JOIN Courses ON Student.StudentID = Courses.StudentID;

-- Example 2: Count Statistics
SELECT 
    COUNT(CASE WHEN Student.StudentID IS NOT NULL AND Courses.CourseID IS NOT NULL THEN 1 END) AS MatchingPairs,
    COUNT(CASE WHEN Student.StudentID IS NOT NULL AND Courses.CourseID IS NULL THEN 1 END) AS StudentsNoCoursess,
    COUNT(CASE WHEN Student.StudentID IS NULL AND Courses.CourseID IS NOT NULL THEN 1 END) AS CoursesNoStudents
FROM Student
LEFT JOIN Courses ON Student.StudentID = Courses.StudentID

UNION ALL

SELECT 
    COUNT(CASE WHEN Student.StudentID IS NOT NULL AND Courses.CourseID IS NOT NULL THEN 1 END),
    COUNT(CASE WHEN Student.StudentID IS NOT NULL AND Courses.CourseID IS NULL THEN 1 END),
    COUNT(CASE WHEN Student.StudentID IS NULL AND Courses.CourseID IS NOT NULL THEN 1 END)
FROM Student
RIGHT JOIN Courses ON Student.StudentID = Courses.StudentID;

-- Example 3: Find All Unmatched Records
SELECT Student.StudentID, Student.Fname, Student.LName,
       Courses.CourseID, Courses.CourseName
FROM Student
LEFT JOIN Courses ON Student.StudentID = Courses.StudentID
WHERE Courses.CourseID IS NULL

UNION

SELECT Student.StudentID, Student.Fname, Student.LName,
       Courses.CourseID, Courses.CourseName
FROM Student
RIGHT JOIN Courses ON Student.StudentID = Courses.StudentID
WHERE Student.StudentID IS NULL;


USE sql_learn;
-- FUNCTIONS
-- CONVERSION FUNCTIONS
/* The conversion built-in functions are used to convert a expr from one data type to another

Function		Syntax						Description
CAST		CAST(expr AS datatype)
CONVERT		CONVERT(datatype,expr)			Returns value of specfied datatype on success
PARSE		PARSE(value AS datatype)		Throws error on failre
TRY_CAST	TRY_CAST(expr AS datatype)
TRY_CONVERT	TRY_CONVERT(datatype,expr)		Returns value of specified datatype on success
TRY PARSE	TRY_PARSE(value AS datatype)	NULL on falure
*/

-- Example 1: CAST - Convert String to Number
SELECT StudentID, Fname, LName, Marks,
       CAST(Marks AS CHAR(5)) AS MarksAsText,
       CAST('100' AS SIGNED INT) * 2 AS StringToNumber
FROM Student
LIMIT 5;

-- Example 2: Convert to Decimal (with precision) 
SELECT StudentID, Fname, Marks,
		CAST(Marks AS DECIMAL(5, 2)) AS MarksDecimal
FROM Student
LIMIT 5;

-- Example 3: String to Signed Integer
SELECT 
       CAST('50' AS SIGNED) + 20 AS AddNumbers,
       CAST('100' AS SIGNED) * 2 AS MultiplyNumbers;

-- Example 4: Using COALESCE with CAST

SELECT StudentID, Fname, LName,
       CAST(StudentID AS CHAR) AS IDText,
       CAST(Marks AS DECIMAL(5,1)) AS MarksPrecision,
       CONCAT(CAST(Marks AS CHAR), ' out of 100') AS MarksDescription
FROM Student
LIMIT 5;

-- Example 5: Try Without Error Handling
SELECT StudentID , Fname,
	CAST(Marks AS SIGNED) AS SafeConversion,
    COALESCE(CAST(Marks AS DECIMAL(5,2)), 0) AS SafeWithDefault
FROM Student
LIMIT 5;

-- Get All Students with Text Conversions
SELECT StudentID,
	CONCAT(Fname, ' ', LName) AS FullName,
    CAST(Marks AS CHAR) AS MarksText,
    CAST(CAST(Marks AS DECIMAL(5,1)) / 100 AS CHAR) AS PercentageText
FROM Student
WHERE Marks > 75
LIMIT 10;

-- Convert and Calculate
SELECT StudentID, Fname,
	Marks AS OriginalMarks,
    CAST(Marks AS SIGNED) + 10 AS MarksPlus10,
    CAST(Marks AS DECIMAL(5,2)) / 100 AS PercentageOfHundered
FROM Student
LIMIT 5;

use sql_learn;

/** Logical Functions

Logical functions can be used to display one of several values based on a logical conditions

Function

CHOOSE

IIF

Syntax
CHOOSE ( index, val_1, val_2 [, val_n ])

IIF ( boolean_expr, true_value, false_value )

Description
Return a specified index from a list of values. Return
NULL, if index is 0 or greater than number of items
Return one of two values, based on whether the
Boolean expr evaluates to true or false
**/
-- IF FUNCTION
SELECT IF(1>10, 'True', 'False');

use sql_learn;

-- Example 1: Basic IF - Pass or Fail
SELECT StudentID, Fname, LName, Marks,
	IF(Marks >= 70, 'PASS', 'FAIL') AS Status
FROM Student;

SELECT * FROM Student;

-- Example 2: Grade Classification
SELECT StudentID, Fname, LName, Marks, 
	IF(Marks >= 90, "A",
		IF(Marks >= 80, "B",
			IF(Marks >= 70, "C", "F"))) AS Grade
FROM Student
ORDER BY Marks DESC;

-- Example 3: Performance Category
SELECT StudentID, Fname, LName, Marks,
	IF (Marks > 80, "Excellent", "Good") AS Performance
FROM Student
WHERE Marks > 60;

-- Example 4: Calculate Bonus Based on Performance
SELECT StudentID, FName, LName, Marks,
	IF(Marks >= 80, Marks * 0.10,
		IF(Marks >= 70, Marks * 0.05, 0)) AS Bonus
FROM Student
ORDER BY Bonus DESC;

-- Example 5: Scholarship Eligibility
SELECT StudentID, Fname, LName, City, Marks,
	IF(Marks >= 85, "Eligible", "Not Eligible") AS ScholarshipStatus
FROM Student;

-- Example 6: Mark Range Classification
SELECT StudentID, Fname, Marks,
	IF(Marks >= 90, "Outstanding",
		IF(Marks >= 75, "Above Average",
			IF(Marks >= 60, "Average", "Below Average"))) AS Classification
FROM Student
ORDER BY Marks DESC;


use sql_learn;

-- Example 7: Conditional Concatenation
SELECT StudentID,
	CONCAT(Fname, " ", LName) AS FullName,
    Marks,
    CONCAT("Student: ", Fname, " - Status: ",
			IF(Marks >= 75, "PASS", "FAIL")) AS DetailedStatus
	FROM Student
    LIMIT 5;
    
SELECT * FROM Courses;

-- Example 8: IF with JOINs
SELECT Student.StudentID, Student.Fname, Student.Marks,
	IF(Courses.CourseID IS NOT NULL, "Has Course", "No Course") AS CourseStatus
FROM Student
LEFT JOIN Courses ON Student.StudentID = Courses.StudentID
LIMIT 10;

-- Example 9: Multiple Conditions with AND/OR
SELECT StudentID, Fname, Marks,
	IF(Marks >= 80 AND FName LIKE "J%", "Excellence Starting with J",
		IF(Marks >= 75, "Good Student", "Needs Improvement")) AS Comment
FROM Student;

-- Example 10: Comparison - IF vs CASE
-- Using IF (Nested)
SELECT Fname, Marks,
       IF(Marks >= 90, 'A', 
          IF(Marks >= 80, 'B', 
             IF(Marks >= 70, 'C', 'F'))) AS Grade
FROM Student;
-- Using CASE (Cleaner for Multiple Conditions)
SELECT Fname, Marks,
       CASE 
           WHEN Marks >= 90 THEN 'A'
           WHEN Marks >= 80 THEN 'B'
           WHEN Marks >= 70 THEN 'C'
           ELSE 'F'
       END AS Grade
FROM Student;

-- MATH FUNCTIONS
SELECT ABS(SQRT(16) - POW(4, 2)) AS RESULTSET;    

SELECT POWER(2, 9);

-- AGGREGATE FUNCTIONS
USE sql_learn;
-- AVERAGE
SELECT * FROM student;
SELECT AVG(Marks) AS AverageMarks
FROM Student;

-- Average Marks by City
SELECT City,
	ROUND(AVG(Marks), 2) AS AverageMarks,
    COUNT(*) AS TotalStudents
FROM Student
GROUP BY City
ORDER BY AverageMarks DESC;

-- Students Above Average
SELECT StudentID, Fname, Lname, Marks,
	ROUND(AVG(Marks) OVER (), 2) AS ClassAverage,
    IF (Marks > (SELECT AVG(Marks) FROM STUDENT), 'Above Average', 'Below Average') AS Perfomance
FROM Student
ORDER BY Marks DESC;

-- Average Marks with Grade Comparison
SELECT City,
	ROUND(AVG(Marks), 2) AS CityAVerageMarks,
		IF(AVG(Marks)  >= 80, "Excellent City",
			IF(AVG(Marks) >= 70, "Good City", "Needs Improvement")) AS CityPerformance
FROM Student
GROUP BY City
ORDER BY CityAverageMarks DESC;

-- Average Marks with Student COUNT
SELECT
	ROUND(AVG(Marks), 2) AS OverallAverage,
    COUNT(*) AS TotalStudents,
    MIN(Marks) AS LowestMark,
    Max(Marks) AS HighestMark
FROM Student;

-- Average with JOIN - Average Marks per Course
SELECT Courses.CourseName,
	ROUND(AVG(Student.Marks), 2) AS AvgMarksForCourse,
    COUNT(Student.StudentID) AS StudentCount
FROM Student
INNER JOIN Courses ON Student.StudentID = Courses.StudentID
GROUP BY Courses.CourseName
ORDER BY AvgMarksForCourse DESC;

-- Compare Individual to Average
SELECT StudentID, FName, LName, Marks,
	ROUND(AVG(Marks) OVER (), 2) AS ClassAverge,
    ROUND(Marks - AVG(Marks) OVER (), 2) AS DifferenceFromAverage
FROM Student
ORDER BY DifferenceFromAverage DESC;

-- HAVING - Cities with Average Above 80
SELECT City,
       ROUND(AVG(Marks), 2) AS CityAverage,
       COUNT(*) AS StudentCount
FROM Student
GROUP BY City
HAVING AVG(Marks) > 80
ORDER BY CityAverage DESC;

use sql_learn;

-- Example 1: Get AVG, MIN, MAX, SUM of Marks from Student Table
SELECT AVG(Marks) AS AVGMARKS,
MIN(Marks) AS MINMARKS,
MAX(Marks) AS MAXMARKS,
SUM(Marks) AS SUMMARKS
FROM Student;

-- Example 2: Get Student Count for Each City
SELECT City,
	COUNT(*) AS StudentCount
FROM Student
GROUP BY City
ORDER BY STudentCount DESC;

-- STRING FUNCTIONS
/*
================================================================================
STRING FUNCTIONS
================================================================================
Description:
· String functions perform operations on string input values and return 
  either string or numeric values
· When string functions receive non-string arguments, the input type is 
  implicitly converted to text data type
· These functions are essential for data cleaning, manipulation, and formatting

================================================================================
FUNCTION REFERENCE TABLE:
================================================================================

Function Name: LTRIM
Syntax:        LTRIM(char_expr)
Description:   Removes leading blanks/spaces from the beginning of a string
Example:       LTRIM('   Hello') → 'Hello'

---

Function Name: RTRIM
Syntax:        RTRIM(char_expr)
Description:   Removes trailing blanks/spaces from the end of a string
Example:       RTRIM('Hello   ') → 'Hello'

---

Function Name: CHAR
Syntax:        CHAR(int_expr)
Description:   Converts an ASCII integer code to its corresponding character
Example:       CHAR(65) → 'A'

---

Function Name: CHARINDEX
Syntax:        CHARINDEX(exprToFind, exprToSearch [, start_location])
Description:   Searches for a substring within another string and returns 
               the starting position if found (returns 0 if not found)
Example:       CHARINDEX('world', 'hello world') → 7

---

Function Name: STR
Syntax:        STR(expression)
Description:   Converts numeric data into character/string data format
Example:       STR(123.45) → '123.45'

---

Function Name: CONCAT
Syntax:        CONCAT(str1, str2, str3, ...)
Description:   Concatenates (joins) two or more string values together
               to create a single string
Example:       CONCAT('Hello', ' ', 'World') → 'Hello World'

================================================================================
ADDITIONAL COMMON STRING FUNCTIONS:
================================================================================

Function Name: SUBSTRING / SUBSTR
Syntax:        SUBSTRING(str, start, length)
Description:   Extracts a portion of a string starting at position 'start'
               for 'length' characters
Example:       SUBSTRING('Hello World', 1, 5) → 'Hello'

---

Function Name: LENGTH / LEN
Syntax:        LENGTH(str)
Description:   Returns the number of characters in a string
Example:       LENGTH('Hello') → 5

---

Function Name: UPPER
Syntax:        UPPER(str)
Description:   Converts all characters in a string to uppercase
Example:       UPPER('hello') → 'HELLO'

---

Function Name: LOWER
Syntax:        LOWER(str)
Description:   Converts all characters in a string to lowercase
Example:       LOWER('HELLO') → 'hello'

---

Function Name: REPLACE
Syntax:        REPLACE(str, from_str, to_str)
Description:   Replaces all occurrences of a substring with another substring
Example:       REPLACE('Hello World', 'World', 'MySQL') → 'Hello MySQL'

---

Function Name: TRIM
Syntax:        TRIM(str)
Description:   Removes both leading and trailing spaces from a string
Example:       TRIM('  Hello  ') → 'Hello'

================================================================================
*/
use sql_learn;
-- REVERSE STATEMENT
SELECT REVERSE("ABC") AS REVERSESTRING;
SELECT LTRIM("       ABC");
SELECT RTRIM("ABC       ");
SELECT TRIM("     abc    ");
SELECT LOWER("ABC");
SELECT UPPER("abc");

-- DATE & TIME FUNCTION
/*
================================================================================
MYSQL DATE FUNCTIONS - CORRECTIONS FROM SQL SERVER
================================================================================

Description:
· MySQL uses different date function syntax compared to SQL Server
· SQL Server uses DATEPART() function for extracting date parts
· MySQL uses individual functions for each date component (MONTH, YEAR, DAY, etc.)
· When migrating queries from SQL Server to MySQL, replace DATEPART() calls
  with the corresponding MySQL functions listed below

================================================================================
DATE FUNCTION COMPARISON TABLE - SQL SERVER vs MYSQL:
================================================================================

EXTRACTING MONTH:
SQL Server Syntax:  DATEPART(mm, date)
MySQL Syntax:       MONTH(date)
Description:        Returns the month number (1-12) from a date
Example:            MONTH('2017-10-12') → 10

---

EXTRACTING YEAR:
SQL Server Syntax:  DATEPART(yyyy, date)
MySQL Syntax:       YEAR(date)
Description:        Returns the year (4-digit) from a date
Example:            YEAR('2017-10-12') → 2017

---

EXTRACTING DAY:
SQL Server Syntax:  DATEPART(dd, date)
MySQL Syntax:       DAY(date)
Description:        Returns the day of the month (1-31) from a date
Example:            DAY('2017-10-12') → 12

---

EXTRACTING QUARTER:
SQL Server Syntax:  DATEPART(qq, date)
MySQL Syntax:       QUARTER(date)
Description:        Returns the quarter (1-4) from a date
                   Q1: Jan-Mar (1), Q2: Apr-Jun (2), 
                   Q3: Jul-Sep (3), Q4: Oct-Dec (4)
Example:            QUARTER('2017-10-12') → 4

---

EXTRACTING WEEK:
SQL Server Syntax:  DATEPART(wk, date)
MySQL Syntax:       WEEK(date)
Description:        Returns the week number (1-52/53) of the year
Example:            WEEK('2017-10-12') → 41

---

EXTRACTING DAY OF WEEK:
SQL Server Syntax:  DATEPART(dw, date)
MySQL Syntax:       DAYOFWEEK(date)
Description:        Returns the day of the week (1-7)
                   1=Sunday, 2=Monday, 3=Tuesday, 4=Wednesday,
                   5=Thursday, 6=Friday, 7=Saturday
Example:            DAYOFWEEK('2017-10-12') → 5 (Thursday)

---

EXTRACTING DAY OF YEAR:
SQL Server Syntax:  DATEPART(dy, date)
MySQL Syntax:       DAYOFYEAR(date)
Description:        Returns the day number within the year (1-365/366)
Example:            DAYOFYEAR('2017-10-12') → 285

---

EXTRACTING HOUR:
SQL Server Syntax:  DATEPART(hh, time)
MySQL Syntax:       HOUR(time)
Description:        Returns the hour component (0-23) from a datetime value
Example:            HOUR('2017-10-12 14:30:00') → 14

---

EXTRACTING MINUTE:
SQL Server Syntax:  DATEPART(mi, time)
MySQL Syntax:       MINUTE(time)
Description:        Returns the minute component (0-59) from a datetime value
Example:            MINUTE('2017-10-12 14:30:45') → 30

---

EXTRACTING SECOND:
SQL Server Syntax:  DATEPART(ss, time)
MySQL Syntax:       SECOND(time)
Description:        Returns the second component (0-59) from a datetime value
Example:            SECOND('2017-10-12 14:30:45') → 45

================================================================================
ADDITIONAL USEFUL MYSQL DATE FUNCTIONS:
================================================================================

Function Name: NOW()
Syntax:        NOW()
Description:   Returns the current date and time
Example:       NOW() → 2026-08-31 22:52:00

---

Function Name: CURDATE()
Syntax:        CURDATE()
Description:   Returns only the current date (without time)
Example:       CURDATE() → 2026-08-31

---

Function Name: CURTIME()
Syntax:        CURTIME()
Description:   Returns only the current time (without date)
Example:       CURTIME() → 22:52:00

---

Function Name: MONTHNAME()
Syntax:        MONTHNAME(date)
Description:   Returns the full month name as a string
Example:       MONTHNAME('2017-10-12') → October

---

Function Name: DAYNAME()
Syntax:        DAYNAME(date)
Description:   Returns the full day name as a string
Example:       DAYNAME('2017-10-12') → Thursday

---

Function Name: DATE_ADD()
Syntax:        DATE_ADD(date, INTERVAL value unit)
Description:   Adds a specified time interval to a date
Example:       DATE_ADD('2017-10-12', INTERVAL 10 DAY) → 2017-10-22

---

Function Name: DATE_SUB()
Syntax:        DATE_SUB(date, INTERVAL value unit)
Description:   Subtracts a specified time interval from a date
Example:       DATE_SUB('2017-10-12', INTERVAL 10 DAY) → 2017-10-02

---

Function Name: DATEDIFF()
Syntax:        DATEDIFF(date1, date2)
Description:   Returns the number of days between two dates
Example:       DATEDIFF('2017-10-12', '2017-10-02') → 10

---

Function Name: DATE_FORMAT()
Syntax:        DATE_FORMAT(date, format_string)
Description:   Formats a date according to a specified format pattern
Example:       DATE_FORMAT('2017-10-12', '%d-%M-%Y') → 12-October-2017

================================================================================
COMMON DATEADD INTERVAL UNITS:
================================================================================

INTERVAL Unit       Description
INTERVAL ... DAY    Add/subtract days
INTERVAL ... MONTH  Add/subtract months
INTERVAL ... YEAR   Add/subtract years
INTERVAL ... HOUR   Add/subtract hours
INTERVAL ... MINUTE Add/subtract minutes
INTERVAL ... SECOND Add/subtract seconds
INTERVAL ... WEEK   Add/subtract weeks

Examples:
DATE_ADD('2017-10-12', INTERVAL 1 MONTH)   → 2017-11-12
DATE_ADD('2017-10-12', INTERVAL 6 MONTH)   → 2018-04-12
DATE_ADD('2017-10-12', INTERVAL 1 YEAR)    → 2018-10-12
DATE_ADD('2017-10-12', INTERVAL 30 DAY)    → 2017-11-11

================================================================================
KEY MIGRATION TIPS:
================================================================================

✅ Replace all DATEPART(mm, ...) with MONTH(...)
✅ Replace all DATEPART(yyyy, ...) with YEAR(...)
✅ Replace all DATEPART(dd, ...) with DAY(...)
✅ Replace all DATEPART(qq, ...) with QUARTER(...)
✅ Replace all DATEPART(wk, ...) with WEEK(...)
✅ Replace all DATEPART(dw, ...) with DAYOFWEEK(...)
✅ Replace all DATEPART(dy, ...) with DAYOFYEAR(...)
✅ Replace all DATEPART(hh, ...) with HOUR(...)
✅ Replace all DATEPART(mi, ...) with MINUTE(...)
✅ Replace all DATEPART(ss, ...) with SECOND(...)

❌ DATEPART() function does NOT exist in MySQL
❌ Do not try to use SQL Server syntax in MySQL - it will throw an error

================================================================================
*/

SELECT MONTH("2027-10-31");

SELECT DATE_ADD("2027-10-31", INTERVAL 3 MONTH);

SELECT DATE_ADD("2027-10-31", INTERVAL 3 DAY);

use sql_learn;
-- COUNT(*) FROM Student GROUP BY City
SELECT COUNT(*) AS StudentCount
FROM Student
GROUP BY City;

-- With City Name for Clarity
SELECT City, COUNT(*) AS StudentCount
FROM Student
GROUP BY City;

-- HAVING FUNCTION
SELECT City, COUNT(*) AS StudentCount
FROM Student
GROUP BY City
HAVING MIN(Marks) > 70
ORDER BY StudentCount DESC;

SELECT * FROM Student;

/*
================================================================================
STORED PROCEDURES - MYSQL
================================================================================

Definition:
· A stored procedure is a set of SQL statements stored in the database
· Can accept input parameters and return output values
· Improves security, performance, and reusability

MYSQL SYNTAX:

DELIMITER //

CREATE PROCEDURE procedure_name()
BEGIN
    -- SQL statements here
END //

DELIMITER ;

EXECUTION:
CALL procedure_name();

================================================================================
KEY DIFFERENCES: SQL SERVER vs MYSQL
================================================================================

SQL Server:             MySQL:
GO                      DELIMITER // ... DELIMITER ;
AS                      BEGIN ... END
procedure_name          procedure_name()
No BEGIN/END            Requires BEGIN/END

================================================================================
PARAMETER TYPES:
================================================================================

IN param        - Input only
OUT param       - Output only  
INOUT param     - Both input and output

Example:
CREATE PROCEDURE name(IN studentID INT, OUT result VARCHAR(50))

================================================================================
BENEFITS:
================================================================================

✓ Reduces network traffic
✓ Improves security
✓ Reusability
✓ Better performance
✓ Centralized logic

================================================================================
*/
use sql_learn;
DELIMITER //

CREATE PROCEDURE uspGetStudentDetails()
BEGIN
	SELECT * FROM Student;
END //

DELIMITER ;

CALL uspGetStudentDetails();

-- STORED PROCEDURE WITH PARAMETER
DELIMITER //

CREATE PROCEDURE uspGetStudentDetail(IN pCity VARCHAR(30))
BEGIN
	SELECT * FROM Student
    WHERE City = pCity;
END //

DELIMITER ;

CALL uspGetStudentDetail('Nairobi');

use sql_learn;

-- NULL STORED PROCEDURE
DELIMITER //

CREATE PROCEDURE uspGetStudentDetail2(IN pCity VARCHAR(30))
BEGIN
	SELECT * FROM Student
    WHERE pCity IS NULL OR City = pCity;
END//

DELIMITER ;
CALL uspGetStudentDetail2('Nairobi');
CALL uspGETStudentDetail2(NULL);

-- STORED PROCEDURE WITH MULTIPLE PARAMETERS
-- Basic Version
DELIMITER //
CREATE PROCEDURE uspGetStudentDetails(
	IN pCity VARCHAR(30),
    IN PMarks INT
    )
BEGIN
	SELECT * FROM Student
    WHERE (pCity IS NULL OR City = pCity)
    AND (pMarks IS NULL OR Marks = pMarks);
END //

DELIMITER ;
SELECT * FROM Student;
CALL uspGetStudentDetails("Nairobi", 78);
CALL uspGetStudentDetails("Nairobi", NULL);
CALL uspGetStudentDetails(NULL, 85);
CALL uspGetStudentDetails(NULL, NULL);

/* This is multiparameter Stored Procedure
Having Output Parameter*/
use sql_learn;
DELIMITER //

CREATE PROCEDURE uspGetCount(
	IN pCity VARCHAR(30),
    OUT pCount INT
)
BEGIN
	SELECT COUNT(*) INTO pCount
    FROM Student
    WHERE City = pCity;
END //

DELIMITER ;

SELECT * FROM Student;
CALL uspGetCount("Nairobi", @StudentCount);
SELECT @StudentCount;

CALL uspGetCount("Juja", @StudentCount);
SELECT @StudentCount;

-- ERROR HANDLING
DELIMITER //

CREATE PROCEDURE uspTryCatchTest()
BEGIN
	DECLARE v_errno INT;
    DECLARE v_message TEXT;
   
   -- Runs when any SQL error occurs (Like CATCH)
   DECLARE EXIT HANDLER FOR SQLEXCEPTION
   BEGIN
		GET DIAGNOSTICS CONDITION 1
			v_errno = MYSQL_ERRNO,
            v_message = MESSAGE_TEXT;
		
        SELECT v_errno AS ErrorNumber,
				v_message AS ErrorMessage;
	END;
    
    -- Code to try (like TRY)
    SELECT * FROM NoSuchTable;
END //

DELIMITER ;

CALL uspTryCatchTest();

-- USER DEFINED FUNCTIONS
/*
================================================================================
USER DEFINED FUNCTIONS (UDF)
================================================================================

Definition:
· A user defined function is a compact piece of SQL code that can accept
  parameters, perform complex calculations, and return either a single value
  or a table
· Works like functions in programming languages

--------------------------------------------------------------------------------
SCALAR VALUED FUNCTION
--------------------------------------------------------------------------------
· Returns a single value only (for example an integer or a timestamp)
· Can be used anywhere a single value is expected (SELECT list, WHERE clause, etc.)

--------------------------------------------------------------------------------
TABLE VALUED FUNCTION
--------------------------------------------------------------------------------
· Returns a set of rows (a table)
· Useful when multiple rows need to be returned at the same time
· Used in the FROM clause like a table

--------------------------------------------------------------------------------
MYSQL NOTE:
--------------------------------------------------------------------------------
· MySQL supports scalar functions (CREATE FUNCTION ... RETURNS)
· MySQL does not support table valued functions. Use a stored procedure or a
  view to return multiple rows instead.

================================================================================
*/

/*
================================================================================
UDF: SCALAR FUNCTION
================================================================================

Description:
· A scalar function returns a single data value of the type defined in the
  RETURNS clause
· An inline scalar function needs no function body
· When multiple statements are needed, they go inside a BEGIN ... END block

--------------------------------------------------------------------------------
SQL SERVER SYNTAX:
--------------------------------------------------------------------------------
CREATE [OR ALTER] FUNCTION schema_name.function_name(@parameter_name AS parameter_data_type)
RETURNS return_data_type
AS
BEGIN
    -- SQL statements / computation
    RETURN scalar_value;
END;

--------------------------------------------------------------------------------
MYSQL SYNTAX:
--------------------------------------------------------------------------------
DELIMITER //

CREATE FUNCTION function_name(parameter_name parameter_data_type)
RETURNS return_data_type
DETERMINISTIC
BEGIN
    -- SQL statements / computation
    RETURN scalar_value;
END //

DELIMITER ;

--------------------------------------------------------------------------------
KEY DIFFERENCES:
--------------------------------------------------------------------------------
· MySQL has no @ prefix on parameter names
· MySQL has no AS before the parameter data type
· MySQL has no schema prefix (dbo.) in the function name
· MySQL has no OR ALTER (use DROP FUNCTION IF EXISTS first)
· MySQL requires DETERMINISTIC, NO SQL, or READS SQL DATA characteristics
  when binary logging is enabled
· MySQL needs DELIMITER // because the body contains semicolons

--------------------------------------------------------------------------------
CALLING A SCALAR FUNCTION:
--------------------------------------------------------------------------------
· SQL Server: SELECT dbo.function_name(value);
· MySQL:      SELECT function_name(value);

================================================================================
*/
use sql_learn;
-- Function with no parameters
DROP FUNCTION IF EXISTS NoParameters;

DELIMITER //

CREATE FUNCTION NoParameters()
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
	RETURN (SELECT SUM(Marks) FROM Student);
END //

DELIMITER ;

SELECT NoParameters();

use sql_learn;

-- FUNCTION WITH TWO PARAMETERS
DROP FUNCTION  IF EXISTS fullName;

DELIMITER //

CREATE FUNCTION fullName(pFirstName VARCHAR(50), pLastName VARCHAR(50))
RETURNS VARCHAR(200)
DETERMINISTIC
BEGIN
	RETURN CONCAT(pFirstName, SPACE(2), pLastName);
END //

DELIMITER ;

SELECT fullName("Joe", "Root") AS FullName;

SELECT StudentID, fullName(FName, LName) AS FullName
FROM Student;

-- MODIFYING AN EXISTING FUNCTION
-- USE ALTER KEYWORD FOR SQL SERVER, DOES NOT EXIST IN MY SQL
-- ALTER FUNCTION NoParameters()
-- RETURNS INT
-- AS
-- BEGIN
-- RETURN (SELECT AVG(Salary) FROM employee)
-- END
-- FOR MY SQL, DROP THE FUNCTION
use sql_learn;

DROP FUNCTION IF EXISTS NoParameters;

DELIMITER //

CREATE FUNCTION NoParameters()
RETURNS DECIMAL(10, 2)
READS SQL DATA
BEGIN
	RETURN (SELECT AVG(Marks) FROM Student);
END //

DELIMITER ;

SELECT NoParameters();

SELECT * FROM Student
WHERE Marks > NoParameters();

/*
================================================================================
UDF: INLINE TABLE-VALUED FUNCTION
================================================================================

Description:
· An inline table-valued function is a user-defined function that returns a
  table
· It can achieve the functionality of a parameterized view
· It supports parameters in the search conditions of the WHERE clause

Rules (SQL Server):
· The RETURNS clause contains only the keyword TABLE (no column format needed)
· There is no function body delimited by BEGIN and END
· The RETURN clause contains a single SELECT statement in parentheses
· Accepts only constants or @local_variable arguments

--------------------------------------------------------------------------------
SQL SERVER SYNTAX:
--------------------------------------------------------------------------------
CREATE [OR ALTER] FUNCTION schema_name.function_name (@parameter_name AS parameter_data_type)
RETURNS TABLE
AS
RETURN (SELECT ...);

--------------------------------------------------------------------------------
MYSQL NOTE:
--------------------------------------------------------------------------------
· MySQL does NOT support table-valued functions, inline or otherwise
· MySQL functions (CREATE FUNCTION ... RETURNS) can only return a single value
· To get the same result in MySQL, use one of these instead:
    1. A VIEW with a WHERE clause (no parameters)
    2. A STORED PROCEDURE with an IN parameter in the WHERE clause:
         CALL uspGetStudentsByCity('Nairobi');
· Example stored procedure approach:
    DELIMITER //
    CREATE PROCEDURE uspGetStudentsByCity(IN pCity VARCHAR(30))
    BEGIN
        SELECT * FROM Student WHERE City = pCity;
    END //
    DELIMITER ;

================================================================================
*/

/*
================================================================================
UDF: INLINE TABLE-VALUED FUNCTION - MYSQL SYNTAX
================================================================================

MySQL does not support table-valued functions, so the closest equivalents are:

--------------------------------------------------------------------------------
OPTION 1: STORED PROCEDURE WITH A PARAMETER (closest to a parameterized view)
--------------------------------------------------------------------------------
DELIMITER //

CREATE PROCEDURE procedure_name(IN pParameter parameter_data_type)
BEGIN
    SELECT ...
    FROM ...
    WHERE column = pParameter;
END //

DELIMITER ;

Call with:
CALL procedure_name(value);

--------------------------------------------------------------------------------
OPTION 2: VIEW (no parameters, filters a fixed condition)
--------------------------------------------------------------------------------
CREATE OR REPLACE VIEW view_name AS
SELECT ...
FROM ...
WHERE ...;

Query with:
SELECT * FROM view_name;

--------------------------------------------------------------------------------
SQL SERVER vs MYSQL:
--------------------------------------------------------------------------------
· SQL Server: CREATE FUNCTION ... RETURNS TABLE AS RETURN (SELECT ...)
  Used in FROM:  SELECT * FROM dbo.function_name(value);
· MySQL:      CREATE PROCEDURE ... BEGIN SELECT ... END
  Called with:  CALL procedure_name(value);

· SQL Server allows the function in FROM like a table
· MySQL procedures cannot be used inside FROM, so results are retrieved with CALL

================================================================================
*/
/*
MySQL can't return a table from a function, so this can't be replicated as-is.
The closest working version is a stored procedure that returns the top 10 rows.

The original SQL Server code is also incomplete: SELECT TOP 10 has no column
list and no ORDER BY, so it wouldn't run in SQL Server either.

Your Student table has no customer data, so this uses students and their marks.
*/
/*
CREATE FUNCTION TopTenCustomer ()
RETURNS TABLE
AS

RETURN

(
SELECT TOP 10
FROM employee
)
*/


use sql_learn;

DROP PROCEDURE IF EXISTS TopTenStudents;

DELIMITER //

CREATE PROCEDURE TopTenStudents()
BEGIN 
	SELECT StudentID, Fname, LName, Marks
    FROM Student
    ORDER BY Marks DESC
    LIMIT 10;
END //

DELIMITER ;

CALL TopTenStudents();

/*
ALter FUNCTION TopTenCustomer (@empid INT)
RETURNS TABLE
AS
RETURN(
SELECT TOP 5
FROM employee
Where emp_id > @empid
)
Select * from dbo. TopTenCustomer(1003)

*/
-- MySQL can't return a table from a function, so this becomes a stored procedure.
use sql_learn;
DROP PROCEDURE IF EXISTS TopFiveAfterStudent;

DELIMITER //

CREATE PROCEDURE TopFiveAfterStudent(IN pStudentID INT)
BEGIN
	SELECT StudentID, Fname, Lname, Marks
    FROM Student
    WHERE StudentID > pStudentID
    ORDER BY StudentID
    LIMIT 5;
END //

DELIMITER ;

CALL TopFiveAfterStudent(3);




