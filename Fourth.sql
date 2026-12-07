
CREATE DATABASE IF NOT EXISTS company_db;
USE company_db;


CREATE TABLE Employee (
    EmpID       INT PRIMARY KEY,
    FirstName   VARCHAR(50) NOT NULL,
    LastName    VARCHAR(50) NOT NULL,
    Department  VARCHAR(50) NOT NULL,
    Salary      DECIMAL(10,2) NOT NULL,
    HireDate    DATE NOT NULL
);


INSERT INTO Employee (EmpID, FirstName, LastName, Department, Salary, HireDate) VALUES
(101, 'Alice',  'Johnson',  'IT',        6500, '2020-03-15'),
(102, 'Mark',   'Rivera',   'HR',        4800, '2019-07-22'),
(103, 'Sophia', 'Lee',      'Finance',   7200, '2021-01-10'),
(104, 'Daniel', 'Kim',      'IT',        5800, '2018-11-05'),
(105, 'Emma',   'Brown',    'Marketing', 5300, '2022-04-18'),
(106, 'Liam',   'Patel',    'Finance',   6900, '2020-09-29'),
(107, 'Olivia', 'Garcia',   'HR',        4600, '2017-06-30'),
(108, 'Noah',   'Thompson', 'IT',        7500, '2023-02-12'),
(109, 'Ava',    'Martinez', 'Marketing', 5100, '2019-12-02'),
(110, 'Ethan',  'Davis',    'Finance',   8000, '2016-05-14');


SELECT * FROM Employee;

select FirstName,LastName, Salary from Employee;

select * from Employee
where Department ='IT';

select * from Employee
where salary > 6000;

select * from Employee
ORDER BY HireDate desc;

SELECT DISTINCT Department from Employee;

SELECT *
FROM Employee
WHERE FirstName LIKE 'A%';


SELECT *
FROM Employee
where salary BETWEEN 4000 and 7000;

select avg(salary) from Employee;
#List each department along with the number of employees, but only include departments with more than 3 employee

select Department ,count(EmpID)
from Employee
group by Department 
having count(*) >= 3 ;


