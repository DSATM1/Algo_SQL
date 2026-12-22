use LMS_V2
go

select * from Students

update Students
set FirstName = 'Suraj', LastName = 'S P'
where StudentId = 1001

select * from Students

select FirstName, 
LEN(FirstName) as Length_of_Name,
UPPER(firstname) Upper_Case,
LOWER(firstname) as Lower_Case
from Students



