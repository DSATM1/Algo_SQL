/* =====================================================================
   02. WHERE
   One condition per query: =  <>  >  <  >=  <=  BETWEEN  IN  LIKE  IS NULL  IS NOT NULL
   Class questions : 10 (Simple, Medium, Complex)
   Homework        : 20 (5 Simple, 10 Medium, 5 Complex)
   Write your query below each question.
   ===================================================================== */

USE LMS_V2;
GO

/* ---------------------------------------------------------------------
   CLASS QUESTIONS
   --------------------------------------------------------------------- */
select * from Students

-- Q1. [Simple] The Chennai alumni association wants a list of students from Chennai.
--     Show FirstName, LastName and City.
--     Table: Students

select firstname, lastname, city 
from students
where city = 'Chennai'

-- Q2. [Simple] The accounts office wants to call every Inactive student.
--     Show FirstName, LastName, Phone and Status.
--     Table: Students

select firstname, lastname, phone, status 
from students 
where status = 'Inactive' 

-- Q3. [Simple] Which departments are located in Block C? Show DeptCode and DeptName.
--     Table: Departments

select deptcode, deptname, block 
from Departments 
where block = 'C'

-- Q4. [Simple] Show the teachers who have more than 20 years of experience.
--     Show FirstName, LastName and ExperienceYears.
--     Table: Teachers

select firstname, lastname, ExperienceYears 
from Teachers
where ExperienceYears = 20

-- Q5. [Medium] The scholarship committee looks at students with a CGPA from 9.0 to 9.5 (both included).
--     Show FirstName, LastName and CGPA. Use BETWEEN.
--     Table: Students

select firstname, lastname, CGPA
from Students
--where CGPA >= 9.0 and cgpa <= 9.5 
where cgpa between 9 and 9.5

-- Q6. [Medium] The parent meeting for Maharashtra and Kerala families is on the same day.
--     Show FirstName, LastName and State of students from these two states. Use IN.
--     Table: Students

select firstname, lastname, state
from Students
where state In  ('Maharashtra' , 'Kerala')
order by state asc

-- Q7. [Medium] Show the students whose email ID contains the word nair.
--     Show FirstName, LastName and Email.
--     Table: Students

select FirstName, LastName, Email
from Students
where Email  LIKE '%nair%';

-- Q8. [Complex] Students without a phone number can't get SMS alerts. Show FirstName, LastName and Phone
--     for these students. Then try WHERE Phone = NULL. Why does it return no rows?
--     Table: Students

select *
from Students
where phone is null

select phone from Students -- inspect

-- Q9. [Complex] The fee team wants students who pay more than 1,00,000 per semester (FeesPaid / 2).
--     Show FirstName, FeesPaid and the semester amount in a column called FeesPerSemester.
--     Can you use the alias FeesPerSemester in the WHERE clause? Try it.
--     Table: Students

select firstname, FeesPaid as FeesPerSemester 
from Students
where FeesPaid / 2 > 100000

select * from Students

-- Q10. [Complex] Show the students whose first name has exactly 5 letters and starts with S
--      (for example: Sneha, Suhas). Show FirstName and LastName.
--      Table: Students

select firstname, LastName 
from Students
where FirstName like 'S____' 

/* ---------------------------------------------------------------------
   HOMEWORK
   --------------------------------------------------------------------- */

-- HW1. [Simple] Show all students from Hyderabad.
--      Table: Students

SELECT * FROM Students
WHERE CITY = 'Hyderabad'

-- HW2. [Simple] Show the FirstName, LastName and Designation of every Associate Professor.
--      Table: Teachers

SELECT FirstName, LastName, Designation
FROM Teachers
WHERE Designation = 'Associate Professor'

-- HW3. [Simple] Show the students admitted through the Management quota.
--      Show FirstName, LastName and AdmissionType.
--      Table: Students

SELECT FirstName, LastName, AdmissionType
FROM Students
WHERE AdmissionType = 'Management'

-- HW4. [Simple] Show the departments established after 2010. Show DeptCode, DeptName and EstablishedYear.
--      Table: Departments

SELECT DeptCode, DeptName, EstablishedYear
FROM Departments
WHERE EstablishedYear > 2010

-- HW5. [Simple] Show the FirstName, LastName and City of teachers who live in Kochi.
--      Table: Teachers

SELECT FirstName, LastName, City
FROM Teachers 
WHERE CITY = 'KOCHI'

-- HW6. [Medium] Show the students born before 1 June 2005. Show FirstName, LastName and DateOfBirth.
--      Table: Students

SELECT FirstName, LastName, DateOfBirth
FROM Students
WHERE DateOfBirth < '1 June 2005'

-- HW7. [Medium] Show the students whose CGPA is from 6 to 7 (both included). Show FirstName, LastName and CGPA.
--      Table: Students

SELECT FirstName, LastName, CGPA
FROM Students
WHERE CGPA BETWEEN 6 AND 7

-- HW8. [Medium] Show the teachers whose monthly salary is from 70,000 to 1,00,000 (both included).
--      Show FirstName, Designation and Salary.
--      Table: Teachers

SELECT FirstName, Designation, Salary
FROM Teachers
WHERE  SALARY BETWEEN '70000' AND' 100000'

-- HW9. [Medium] The North Karnataka coordinator wants students from Hubballi, Belagavi or Mysuru.
--      Show FirstName, LastName and City. Use IN.
--      Table: Students

SELECT FirstName, LastName, City
FROM Students
WHERE CITY IN ('Hubballi', 'Belagavi' , 'Mysuru')

-- HW10. [Medium] Show the teachers who are the Principal or Visiting Faculty. Use IN.
--       Show FirstName, LastName and Designation.
--       Table: Teachers

SELECT FirstName, LastName, Designation
FROM Teachers
WHERE Designation IN ('Principal' , 'Visiting Faculty')

-- HW11. [Medium] Show the students whose last name starts with Sh (for example: Sharma, Shetty).
--       Show FirstName and LastName.
--       Table: Students

SELECT FirstName, LastName
FROM Students
WHERE LastName LIKE 'Sh%'

-- HW12. [Medium] Show the teachers whose first name ends with the letter a (for example: Meena, Divya).
--       Table: Teachers

SELECT FirstName
FROM Teachers
WHERE FirstName LIKE '%a'

-- HW13. [Medium] Some new students haven't been given a mentor yet. Show their FirstName, LastName and MentorId.
--       Table: Students

SELECT FirstName, LastName, MentorId
FROM Students
WHERE MentorId IS NULL

-- HW14. [Medium] Show the teachers who don't belong to any department. Show FirstName, Designation and DeptId.
--       Table: Teachers

SELECT FirstName, Designation, DeptId
FROM Teachers
WHERE DeptId IS NULL

-- HW15. [Medium] Show the students who are from outside Karnataka. Use <>.
--       Show FirstName, LastName and State.
--       Table: Students

SELECT FirstName, LastName, State
FROM Students
WHERE STATE <> 'Karnataka'

-- HW16. [Complex] Show the students who pay less than 5,000 a month (FeesPaid / 12).
--       Show FirstName, FeesPaid and the monthly amount in a column called MonthlyFee.
--       Table: Students

SELECT FirstName, FeesPaid, FeesPaid / 12 AS MonthlyFee 
FROM Students
WHERE (FeesPaid /12) < 5000

-- HW17. [Complex] Show the students whose first name has exactly 4 letters (for example: Riya, Isha).
--       Table: Students

SELECT FirstName 
FROM Students
WHERE FirstName LIKE '____'

-- HW18. [Complex] HR wants to know which teachers would earn more than 2,00,000 a month after a 10% raise.
--       Show FirstName, Salary and the new salary in a column called NewSalary.
--       Table: Teachers

SELECT FirstName, Salary ,(SALARY * 10/100 ) AS NewSalary
FROM Teachers
WHERE SALARY > '200000'

-- HW19. [Complex] Show the students who will graduate in 2027 (AdmissionYear + 4).
--       Show FirstName, AdmissionYear and GraduationYear.
--       Table: Students

SELECT FirstName, AdmissionYear, AdmissionYear+4 AS GraduationYear
FROM Students
WHERE (AdmissionYear + 4) = 2027

-- HW20. [Complex] Show the students whose last name has a as the SECOND letter (for example: Patil, Nair).
--       Table: Students

SELECT LastName
FROM Students
WHERE LastName LIKE '_a%'