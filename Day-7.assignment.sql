 USE DA_01;
 
 DROP TABLE PRODUCTS;
 
CREATE TABLE Products (
 id INT,
 name VARCHAR(100),
 price DECIMAL(10,2),
 qty INT
 );

INSERT INTO Products VALUES
 (1, 'Pen', 10.00, 100),
 (2, 'Notebook', 25.00, 50),
 (3, 'Pencil', 5.00, 200),
 (4, 'Eraser', 3.00, 300),
 (5, 'Marker', 15.00, 80),
 (6, 'Scale', 20.00, 150),
 (7, 'Sharpener', 8.00, 120),
 (8, 'Geometry Box', 120.00, 40),
 (9, 'Sketch Pen', 60.00, 75),
 (10, 'Crayons', 90.00, 55);
 
 -- add 20rs to every product
select name,price,price+(price+20) as increased_price from products;
-- Display half of each product's quantity. 
select name,price,qty,qty+(qty/2) as half_qty from products;
-- Display double the quantity of every product.
select name,price,qty,qty+(qty*2) as double_qty from products;
-- Find the remaining quantity after selling 10 units.
select name,price,qty,qty+(qty-10) as remaining_qty from products; 
--  Divide the price equally among 5 people. 
select price/5 as each_person from products;
-- Q11. Display products whose price is an even number. 
select*from products where price%2=0;
-- Q12. Display products whose quantity is divisible by 5. 
select*from products where Qty%5=0;
-- Q13. Calculate the price after giving a 10% discount. 
select name,price,price-(price*0.10) as discount_price from products;
-- Q14. Calculate the price after adding ₹15 and then 18% GST. 
 SELECT price,(price + 15) AS price_after_adding_15,(price + 15) * 1.18 AS final_price_with_gst FROM products;
-- Q15. Display the remaining quantity after selling half the stock.
select name,qty,(qty/2) as after_sale from products;
 
 
-- Q6. Increase the quantity of Pen by 50. 
set sql_safe_updates=0;
update products set qty=qty+50 where name='pen';
-- Q7. Reduce the quantity of Pencils by 25. 
update products set qty=qty-25 where name='pencils';
-- Q8. Increase the price of Scale by 10%. 
update products set price=price*0.10 where name='scale';
-- Q9. Double the quantity of Sharpener. 
update products set qty=qty*2 where name='sharpener';
-- Q10. Reduce the price of Crayons by ₹15.
update products set price=price-15 where name='crayons';

SELECT * FROM PRODUCTS;


-- Q2. Delete products whose price is less than ₹10. 
delete from products where price<10;
-- Q3. Delete the Marker record. 
delete from products where name='marker';
-- Q4. Delete products whose quantity is greater than 300. 
delete from products where qty<300;
-- Q5. Delete products whose price is greater than ₹100. 
delete from products where price>100;

DROP TABLE StudentScores;

CREATE TABLE StudentScores ( 
 id INT, 
 name VARCHAR(100), 
 subject VARCHAR(50), 
 marks INT 
 ); 
 
 
INSERT INTO StudentScores VALUES 
 (1, 'Alice', 'Math', 95), 
 (2, 'Bob', 'Math', 76), 
 (3, 'Charlie', 'Math', 59), 
 (4, 'Diana', 'Math', 88), 
 (5, 'Eve', 'Math', 40), 
 (6, 'Frank', 'Math', 95), 
 (7, 'Grace', 'Science', 67), 
 (8, 'Henry', 'Science', 82), 
 (9, 'Ivy', 'English', 91), 
 (10, 'Jack', 'English', 55), 
 (11, 'Kevin', 'Math', 73), 
 (12, 'Lily', 'Science', 48), 
 (13, 'Mia', 'English', 100), 
 (14, 'Noah', 'Math', 64), 
 (15, 'Olivia', 'Science', 79);
 
 SELECT * FROM StudentScores;
 
 -- Q6. Display students who scored 60 or less. 
 select*from studentscores where marks<=60;
-- Q7. Display students who scored more than 70. 
select*from studentscores where marks>70;
-- Q8. Display students who scored less than or equal to 75. 
select*from studentscores where marks<=75;
-- Q9. Display students who scored exactly 100. 
select*from studentscores where marks=100;
-- Q10. Display students who did not score 40. 
select*from studentscores where marks!=40;
-- Q11. Display students who scored more than or equal to 90.
select*from studentscores where marks=90;
-- Q12. Display students who scored less than 65.
select*from studentscores where marks<65;


-- Q6. Set marks to 100 for students who scored exactly 95. 
update studentscores set marks=100 where marks=95;
-- Q7. Increase marks by 15 for students scoring below 60. 
update studentscores set marks=marks+15 where marks<60;
-- Q8. Add 5 marks for students scoring above 75. 
update studentscores set marks=marks+5 where marks>75;
-- Q9. Reduce 3 marks for students scoring above 95. 
update studentscores set marks=marks-3 where marks>95;
-- Q10. Set marks to 75 for students scoring below 50. 
update studentscores set marks=75 where marks<50;
-- Q11. Increase marks by 8 for students scoring exactly 64.
update studentscores set marks=marks+8 where marks=64; 
-- Q12. Reduce 5 marks for students scoring 100.
update studentscores set marks=marks-5 where marks=100;


--  Q6. Delete students who scored exactly 76.
delete from studentscores where marks=76; 
-- Q7. Delete students who scored exactly 100.
delete from studentscores where marks=100;  
-- Q8. Delete students who scored less than 65. 
delete from studentscores where marks<65;
-- Q9. Delete students who scored greater than or equal to 90. 
delete from studentscores where marks<=90; 
-- Q10. Delete students who scored exactly 73.
delete from studentscores where marks=76;  
-- Q11. Delete students who scored exactly 48.
delete from studentscores where marks=48;  
-- Q12. Delete students who scored between 70 and 80 (using comparison operators).
delete from studentscores where marks>70 and marks<80;
set sql_safe_updates=0;
DROP TABLE EMPLOYEES;
CREATE TABLE Employees ( 
 id INT, 
 name VARCHAR(100), 
 department VARCHAR(100), 
 salary INT, 
 isactive BOOLEAN 
 ); 
 
 SELECT *FROM EMPLOYEES;
 
INSERT INTO Employees VALUES 
 (1, 'Rahul Sharma', 'IT', 50000, TRUE), 
 (2, 'Priya Reddy', 'HR', 30000, TRUE), 
 (3, 'Amit Kumar', 'Finance', 45000, FALSE), 
 (4, 'Sneha Patel', 'IT', 35000, TRUE), 
 (5, 'Vikram Singh', 'Finance', 28000, TRUE), 
 (6, 'Anjali Mehta', 'HR', 32000, FALSE), 
 (7, 'Kiran Rao', 'IT', 60000, TRUE), 
 (8, 'Pooja Verma', 'Marketing', 27000, TRUE), 
 (9, 'Ramesh Naidu', 'Sales', 38000, TRUE), 
 (10, 'Deepika Joshi', 'Finance', 52000, TRUE), 
 (11, 'Suresh Babu', 'Marketing', 29000, FALSE), 
 (12, 'Neha Kapoor', 'HR', 41000, TRUE), 
 (13, 'Arjun Reddy', 'IT', 55000, FALSE), 
 (14, 'Lakshmi Devi', 'Sales', 33000, TRUE), 
 (15, 'Nikhil Jain', 'IT', 47000, TRUE);
 
 -- Q6. Display inactive employees or employees earning less than 30000. 
select*from employees where isactive=false or salary<30000;
-- Q7. Display Marketing employees with salary greater than 25000.
select*from employees where department='marketing' and salary>25000; 
-- Q8. Display employees who are not in the Finance department. 
select*from employees where not department='finance';
-- Q9. Display active employees earning more than 50000.
select*from employees where salary>50000; 
-- Q10. Display employees from Sales or HR departments.
select*from employees where department='sales' or department='hr'; 
-- Q11. Display employees who are inactive and belong to the IT department. 
select*from employees where isactive=false and department='it';
-- Q12. Display employees whose salary is less than 40000 and are active. 
select*from employees where salary<40000 and isactive=true;
 SELECT *FROM EMPLOYEES;
-- Update Queries 
-- Q6. Activate all inactive Marketing employees. 
set sql_safe_updates=0;
update employees set isactive=true and department='marketing';
-- Q7. Reduce salary by 2000 for inactive employees. 
update employees set salary=salary-2000 and isactive=false;
-- Q8. Increase salary by 15% for active employees earning more than 50000. 
update employees set salary=salary*1.15 and isactive=true and salary>50000;
-- Q9. Make all Finance employees active. 
update employees set isactive=true and department='finance';
-- Q10. Increase salary by 1000 for IT or Sales employees.
update employees set salary=salary+1000 where department='it' or department='sales';


-- Delete Queries 
-- ================= 
-- Q6. Delete Sales employees or inactive employees. 
delete from employees where department='sales' or isactive=false;
-- Q7. Delete active employees earning more than 55000. 
delete from employees where isactive=true and  salary>55000;
-- Q8. Delete employees who are not in the IT or HR departments. 
delete from employees where not department='it' or department='hr';
-- Q9. Delete employees whose salary is below 30000 and are inactive. 
delete from employees where salary<30000 and isactive=false;
-- Q10. Delete employees from the Marketing department or whose salary is greater than 50000.
delete from employees where department='marketing' or salary>50000;

