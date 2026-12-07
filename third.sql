CREATE DATABASE college;

use college;

create TABLE teacher (
    id int not null ,
    name char not null ,
    subject char ,
    salary float DEFAULT(0)
);

alter table teacher
MODIFY name char(100) not null;

alter table teacher
MODIFY subject char(100) not null;

INSERT into teacher
VALUES
(23 , "ajay" , "math" , 50000),
(47 , "bharat" , "english" , 60000),
(18 , "chetan" , "chemistry" , 45000),
(9 , "divya" , "physics" , 75000);

select * from teacher ;


select name from teacher 
where salary > 50000;


alter table teacher 
change salary ctc float default(0);

update teacher 
set ctc = ctc + ctc*(25/100);

select ctc from teacher;

alter table teacher 
drop column city;

alter table teacher
add column city char(100) DEFAULT('gurgoan');

select * from teacher;

alter table teacher 
drop column  ctc;


use college;

create table student(
    roll_no int not null,
    name char(100) not null,
    city char(100),
    marks float DEFAULT(0),
    PRIMARY KEY (roll_no)
);

insert into student
values 
(110 , "adam" , "delhi" , 76),
(108 , "bob" , "mumbai" , 65),
(124 , "casey" , "pune" , 94),
(112 , "duke" , "pune" , 80);

select * from student ;

select name from student 
where marks>=75;

select city from student ;

select city, max(marks)
from student 
group by city;

select  avg(marks)
from student ;

alter table student 
add column grade char(100) DEFAULT('F');

update student set grade = 'O' where marks>80;
update student set grade = 'A' where marks between 70 and 80;
update student set grade = 'B' where marks BETWEEN 60 AND 80;
