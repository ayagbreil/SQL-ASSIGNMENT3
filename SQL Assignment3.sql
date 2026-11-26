--A- Basic Questions:
--Q1-------
SELECT COUNT(*) AS TotalRecords
FROM student_grades_assignment;
--Q2-------
SELECT AVG(Grade) AS AverageGrade
FROM student_grades_assignment;
--Q3-------
SELECT MAX(Grade) AS HighestGrade
FROM student_grades_assignment;
--Q4-------
SELECT MIN(Grade) AS LowestGrade
FROM student_grades_assignment;
--Q5-------
SELECT COUNT(DISTINCT StudentID) AS DistinctStudents
FROM student_grades_assignment;
--Q6-------
SELECT CourseID, AVG(Grade) AS AverageGradeForEachCourse
FROM student_grades_assignment
GROUP BY CourseID;
--Q7-------
SELECT Department, COUNT(DISTINCT StudentID) AS NumberOfStudentsInEachDepartment
FROM student_grades_assignment
GROUP BY Department;
--Q8-------
SELECT CourseID, MAX(Grade) AS MaximumGradeForEachCourse
FROM student_grades_assignment
GROUP BY CourseID;
--Q9-------
SELECT Department, MIN(Grade) AS MinimumGradeForEachCourse
FROM student_grades_assignment
GROUP BY Department;
--Q10------
SELECT StudentID, COUNT(DISTINCT CourseID) AS NumberOfCourses
FROM student_grades_assignment
GROUP BY StudentID;
--B- Intermediate Questions:
--Q11------
SELECT CourseID, AVG(Grade) AS AverageGrade
FROM student_grades_assignment
GROUP BY CourseID
HAVING AVG(Grade) > 75;
--Q12------
SELECT StudentID, COUNT(DISTINCT CourseID) AS NumberOfCourses
FROM student_grades_assignment
GROUP BY StudentID
HAVING COUNT(DISTINCT CourseID) > 3;
--Q13------
SELECT Department, AVG(Grade) AS AverageGrade
FROM student_grades_assignment
GROUP BY Department
HAVING AVG(Grade) < 65;
--Q14------
SELECT StudentID, MAX(Grade) AS MaximumGrade
FROM student_grades_assignment
GROUP BY StudentID
HAVING MAX(Grade) = 100;
--Q15------
SELECT CourseID, COUNT(DISTINCT StudentID) AS NumberOfStudents
FROM student_grades_assignment
GROUP BY CourseID
HAVING COUNT(DISTINCT StudentID) >= 20;
--C- Advanced Questions:
--Q16------
SELECT StudentID,
       COUNT(DISTINCT CourseID) AS NumberOfCourses,
       AVG(Grade) AS AverageGrade
FROM student_grades_assignment
GROUP BY StudentID
HAVING COUNT(DISTINCT CourseID) >= 4
AND AVG(Grade) > 80;
--Q17------
SELECT Department,
       MAX(Grade) AS MaximumGrade,
       AVG(Grade) AS AverageGrade
FROM student_grades_assignment
GROUP BY Department
HAVING MAX(Grade) >= 2 * AVG(Grade);
--Q18------
SELECT CourseID, AVG(Grade) AS AverageGrade
FROM student_grades_assignment
GROUP BY CourseID
HAVING AVG(Grade) >
(
    SELECT AVG(Grade)
    FROM student_grades_assignment
);
--Q19------
SELECT StudentID, MIN(Grade) AS LowestGrade
FROM student_grades_assignment
GROUP BY StudentID
HAVING MIN(Grade) > 70;
--Q20------
SELECT StudentID, MIN(Grade) AS LowestGrade
FROM student_grades_assignment
GROUP BY StudentID
HAVING MIN(Grade) > 70;

