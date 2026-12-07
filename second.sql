USE shreya ;

INSERT INTO student
VALUES
(103 , "krrish" , 20),
(104 , "aditya"  , 24);

SELECT roll_no , name from student;

SELECT DISTINCT roll_no from student ;

select name from student
where age>= 20;

select name , roll_no from student 
where age>= 20 and roll_no>= 102;


select name from student 
where age>= 20 or roll_no = 103;

select name from student 
where age BETWEEN 15 and 20;

select name from student 
where age in (12,20,21);

select * from student ;

select name from student 
where age not in (12,20,21);

select name from student
limit 2 ;


SELECT name , roll_no from student 
ORDER BY age DESC;


SELECT * from student;

select max(age)
from student;

SELECT count(age) from student
where age>=12;

SELECT min(age)
from student;

select avg(age)
from student;

SELECT sum(age)
from student;

SELECT count(roll_no) from student
GROUP BY age ;


SELECT age ,count(roll_no) from student
GROUP BY age 
HAVING age>= 15 ;

ALTER TABLE student ADD COLUMN marks INT DEFAULT 0;

UPDATE student SET marks = 85 WHERE roll_no = 101;
UPDATE student SET marks = 72 WHERE roll_no = 102;
UPDATE student SET marks = 90 WHERE roll_no = 103;
UPDATE student SET marks = 68 WHERE roll_no = 104;



