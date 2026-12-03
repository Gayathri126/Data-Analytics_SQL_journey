USE DA_01;

CREATE TABLE DEPARTMENTS(
dept_id INT PRIMARY KEY,
dept_name VARCHAR(50) NOT NULL UNIQUE,
location VARCHAR(50) DEFAULT 'Hyderabad',
budget DECIMAL(10,2) CHECK (budget > 0)
);

SELECT *FROM DEPARTMENTS;

CREATE TABLE STUDENTS(
student_id INT PRIMARY KEY,
student_name VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE,
age INT CHECK (age >= 18),
gender VARCHAR(10) NOT NULL,
city VARCHAR(50) DEFAULT 'Hyderabad',
fees DECIMAL(10,2) CHECK (fees >= 0), 
dept_id INT,
FOREIGN KEY (dept_id) REFERENCES DEPARTMENTS(dept_id)
);

SELECT *FROM STUDENTS;	

INSERT INTO DEPARTMENTS (dept_id, dept_name, location, budget)
VALUES
(101,'Computer Science', 'Hyderabad', 500000),
(102, 'Electronics', 'Bangalore', 400000),
(103, 'Mechanical', 'Chennai', 350000),
(104, 'Civil', 'Mumbai', 300000),
(105, 'Information Technology', 'Hyderabad', 450000);

INSERT INTO STUDENTS(student_id,student_name,email,age,gender,city,fees,dept_id)
VALUES
(111,'gayi','gayi@gmail.com',25,'female','srikakulam',45000,101),
(222,'ramu','ramu@gmail.com',23,'male','vijayanagaram',40000,102),
(333,'hema','hema@gmail.com',22,'female','vizag',35000,103),
(444,'naidu','naidu@gmail.com',25,'male','east godawari',32000,104),
(555,'bhim','bhim@gmail.com',29,'male','west godawari',36000,105),
(666,'sita','sita@gmail.com',33,'female','kurnool',32000,101),
(777,'raju','raju@gmail.com',22,'male','kadapa',38000,102),
(888,'ravan','ravan@gmail.com',27,'male','hyderabad',37000,103),
(999,'pravali','pravali@gmail.com',21,'female','nellore',20000,104),
(1000,'bitu','bitu@gmail.com',20,'male','nizampet',10000,105);

-- 1. Insert two students with the same student_id.
INSERT INTO STUDENTS(student_id,student_name,email,age,gender,city,fees,dept_id)
VALUES
(111,'gayi','gayi@gmail.com',25,'female','srikakulam',45000,101),
(111,'ramu','ramu@gmail.com',23,'male','vijayanagaram',40000,102)

-- Insert a student with a NULL student_id.
INSERT into students(student_id,student_name,email,age,gender,city,fees,dept_id)values
(null,'bitu','bitu@gmail.com',20,'male','nizampet',10000,105);

-- Insert two students with the same email address.
insert into students values(999,'pravali','pravali@gmail.com',21,'female','nellore',20000,104),
(1000,'bitu','pravali@gmail.com',20,'male','nizampet',10000,105);

-- update same email to another student
update students set email='bhavana@gmail.com' where student_name='hema';

--  NOT NULL Constraint – 2 Violations
-- Insert a student without providing the student_name.
insert into students (student_id,student_name,email,age,gender,city,fees,dept_id) values
(113,null,'ayyo@gmail.com',24,'female','hyderabad',49000,006);
-- Insert a student with NULL gender.
insert into students values(114,'babu','babu@gmail.com',23,null,'bangalore',50000,005);
select*from students;
-- DEFAULT Constraint – 2 Testing Scenarios
-- Insert a student without specifying the city column. Verify whether the default value Hyderabad is inserted.
INSERT INTO STUDENTS VALUES(114,'NANI','NANI@GMAIL.COM',21,'MALE',DEFAULT,49000,001);
-- Insert a student with an explicitly specified city, such as Vizag. Verify whether the explicitly provided value is stored instead of the default.
INSERT INTO STUDENTS VALUES(222,'ramu','ramu@gmail.com',23,'male','vijayanagaram',40000,102);

-- CHECK Constraint – 2 Violations
-- Insert a student whose age is 15.
INSERT INTO STUDENTS VALUES(116,'SAI','HI@GMAIL.COM',22,'MALE','BANGALORE',50000,003);

-- Insert a student with negative fees, such as -5000.
INSERT INTO STUDENTS VALUES(117,'DIVYA','DIVYA@GMAIL.COM',30,'FEMALE','HYDERABAD',-5000,004)











																		













