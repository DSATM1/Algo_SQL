GO

CREATE VIEW VW_stud_details
AS
SELECT
    S.FirstName,
    S.LastName,
    T.FirstName AS MentorName,
    D.DeptName AS DeptName
FROM Students S
LEFT JOIN Departments D ON S.DeptId = D.DeptId
LEFT JOIN Teachers T ON S.MentorId = T.TeacherId;
GO

SELECT * FROM VW_stud_details;

--ALTER VIEW VW_stud_details
--AS
--SELECT
--    S.FirstName,
--    S.LastName,
--    T.FirstName AS MentorName,
--    D.DeptName AS DeptName
--FROM Students S
--LEFT JOIN Departments D ON S.DeptId = D.DeptId
--LEFT JOIN Teachers T ON S.MentorId = T.TeacherId;
--GO



use LMS_V2
GO

select * from Students
select * from teachers
select * from Departments