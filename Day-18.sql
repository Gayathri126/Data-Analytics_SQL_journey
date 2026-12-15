USE DA9;
DROP TABLE EMPLOYEES;
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    salary DECIMAL(10,2),
    experience INT,
    city VARCHAR(30)
);
INSERT INTO Employees VALUES
(101,'Rahul','IT',65000,5,'Hyderabad'),
(102,'Priya','HR',45000,3,'Chennai'),
(103,'Amit','Finance',70000,6,'Bangalore'),
(104,'Sneha','IT',80000,8,'Hyderabad'),
(105,'Kiran','Sales',40000,2,'Pune');

SELECT * FROM Employees;
-- PART 1: IN PARAMETERS
-- IN parameters accept values from the caller.

-- Example 1: Get Employee By ID

DELIMITER //

CREATE PROCEDURE GetEmployeeById(IN eid INT)
BEGIN
    SELECT *
    FROM Employees
    WHERE emp_id = eid;
END //

DELIMITER ;

CALL GetEmployeeById(101);

-- Example 2: Get Employees By Department

DELIMITER //

CREATE PROCEDURE GetEmployeesByDepartment(IN dept VARCHAR(30))
BEGIN
    SELECT *
    FROM Employees
    WHERE department = dept;
END //

DELIMITER ;

CALL GetEmployeesByDepartment('IT');


-- Example 3: Get Employee By Name

DELIMITER //

CREATE PROCEDURE GetEmployeeByName(IN ename VARCHAR(50))
BEGIN
    SELECT *
    FROM Employees
    WHERE emp_name = ename;
END //

DELIMITER ;

CALL GetEmployeeByName('Rahul');

-- Example 4: Employees Within Salary Range

DELIMITER //

CREATE PROCEDURE SalaryRange(
    IN minSal DECIMAL(10,2),
    IN maxSal DECIMAL(10,2)
)
BEGIN
    SELECT *
    FROM Employees
    WHERE salary BETWEEN minSal AND maxSal;
END //

DELIMITER ;

CALL SalaryRange(40000,70000);

-- Example 5: Department And Minimum Experience

DELIMITER //

CREATE PROCEDURE DeptExperience(
    IN dept VARCHAR(30),
    IN exp INT
)
BEGIN
    SELECT *
    FROM Employees
    WHERE department = dept
    AND experience >= exp;
END //

DELIMITER ;

CALL DeptExperience('IT',5);

-- PART 2: OUT PARAMETERS
-- OUT parameters return values from the procedure.
-- =====================================================
-- Example 6: Get Total Number Of Employees

DELIMITER //

CREATE PROCEDURE TotalEmployees(OUT total INT)
BEGIN
    SELECT COUNT(*)
    INTO total
    FROM Employees;
END //

DELIMITER ;

CALL TotalEmployees(@t);
SELECT @t AS Total_Employees;

-- Example 7: Get Minimum Experience

DELIMITER //

CREATE PROCEDURE LowestExperience(OUT exp INT)
BEGIN
    SELECT MIN(experience)
    INTO exp
    FROM Employees;
END //

DELIMITER ;

CALL LowestExperience(@min_exp);
SELECT @min_exp AS Minimum_Experience;

-- Example 8: Get Hyderabad Employee Count

DELIMITER //

CREATE PROCEDURE HyderabadCount(OUT cnt INT)
BEGIN
    SELECT COUNT(*)
    INTO cnt
    FROM Employees
    WHERE city = 'Hyderabad';
END //

DELIMITER ;

CALL HyderabadCount(@hyd_count);
SELECT @hyd_count AS Hyderabad_Employees;

-- Example 9: Get Highest Salary

DELIMITER //

CREATE PROCEDURE HighestSalary(OUT sal DECIMAL(10,2))
BEGIN
    SELECT MAX(salary)
    INTO sal
    FROM Employees;
END //

DELIMITER ;

CALL HighestSalary(@max_sal);
SELECT @max_sal AS Highest_Salary;

-- =====================================================
-- PART 3: INOUT PARAMETERS
-- INOUT parameters accept an input value and return
-- a modified or calculated value.
-- =====================================================

-- Example 10: Add Bonus To Employee Salary

DELIMITER //

CREATE PROCEDURE AddBonus(
    IN empid INT,
    INOUT bonus DECIMAL(10,2)
)
BEGIN
    UPDATE Employees
    SET salary = salary + bonus
    WHERE emp_id = empid;

    SELECT salary
    INTO bonus
    FROM Employees
    WHERE emp_id = empid;
END //

DELIMITER ;

SET @b = 5000;

CALL AddBonus(101,@b);

SELECT @b AS Updated_Salary;

-- Example 11: Deduct Amount From Employee Salary

DELIMITER //

CREATE PROCEDURE DeductSalary(
    IN empid INT,
    INOUT amount DECIMAL(10,2)
)
BEGIN
    UPDATE Employees
    SET salary = salary - amount
    WHERE emp_id = empid;

    SELECT salary
    INTO amount
    FROM Employees
    WHERE emp_id = empid;
END //

DELIMITER ;

SET @deduction = 5000;

CALL DeductSalary(101,@deduction);

SELECT @deduction AS Updated_Salary;

-- Example 12: Calculate Bonus Percentage

DELIMITER //

CREATE PROCEDURE CalculateBonus(
    IN salary DECIMAL(10,2),
    INOUT bonus DECIMAL(10,2)
)
BEGIN
    SET bonus = salary * bonus / 100;
END //

DELIMITER ;

SET @bonus_percentage = 10;

CALL CalculateBonus(65000,@bonus_percentage);

SELECT @bonus_percentage AS Bonus_Amount;

-- FINAL: DISPLAY EMPLOYEE TABLE
-- =====================================================

SELECT * FROM Employees;
