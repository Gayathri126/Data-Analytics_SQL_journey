use da9;
DROP TABLE EMPLOYEES;
DROP TABLE DEPARTMENTS;

CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(100),
    department_id INT,
    salary DECIMAL(10,2)
);
 
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);
 
CREATE TABLE Projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100),
    emp_id INT
);
 
INSERT INTO Departments (department_id, department_name) VALUES
(1, 'Human Resources'), (2, 'Engineering'), (3, 'Marketing'), (4, 'Finance'), (5, 'Operations'),(6,'HR');
 
INSERT INTO Employees (emp_id, name, department_id, salary) VALUES
(101, 'Arjun', 1, 50000), (102, 'Bhavana', 2, 65000), (103, 'Charan', 2, 72000),
(104, 'Divya', 3, 45000), (105, 'Eswar', NULL, 40000), (106, 'Farhan', 4, 55000),
(107, 'Gowri', 2, 62000), (108, 'Harish', 5, 48000), (109, 'Ishita', NULL, 53000),
(110, 'Jagan', 3, 60000);
 
INSERT INTO Projects (project_id, project_name, emp_id) VALUES
(201, 'Website Redesign', 102), (202, 'Mobile Banking App', 103), (203, 'Marketing Campaign', 104),
(204, 'Payroll System', 106), (205, 'Backend Optimization', 107), (206, 'Cloud Migration', 102),
(207, 'Customer Analytics', 110), (208, 'Inventory System', NULL);

SELECT* FROM EMPLOYEES;
SELECT* FROM DEPARTMENTS;
SELECT* FROM PROJECTS;

-- GET EMPLOYEES WITH THEIR DEPARTMENTS
SELECT E.EMP_ID,E.NAME,D.DEPARTMENT_NAME
FROM EMPLOYEES E
JOIN  DEPARTMENTS D
ON E.DEPARTMENT_ID=D.DEPARTMENT_ID;

-- GET EMPLOYEES WITH THE PROJECTS
SELECT E.EMP_ID,E.NAME,P.PROJECT_NAME
FROM EMPLOYEES E
JOIN PROJECTS P
ON E.EMP_ID=P.EMP_ID;

-- GET ALL EMPLOYEES WITH THEIR DEPARTMENTS EVEN (IF WITH NO DEPARTMENT)
SELECT E.EMP_ID,E.NAME,D.DEPARTMENT_NAME
FROM EMPLOYEES E
LEFT JOIN DEPARTMENTS D
ON E.DEPARTMENT_ID= D.DEPARTMENT_ID;


-- GET ALL EMPLOYEES WITH THEIR PROJECTS EVEN( IF NO PROJECT)
SELECT E.EMP_ID,E.NAME,P.PROJECT_NAME
FROM EMPLOYEES E
LEFT JOIN PROJECTS P
ON E.EMP_ID= P.EMP_ID;

-- GET ALL PROJECTS WITH EMPLOYEES.
SELECT P.PROJECT_ID,PROJECT_NAME,E.NAME
FROM PROJECTS P
LEFT JOIN EMPLOYEES E
ON P.EMP_ID=E.EMP_ID;

-- GET ALL DEPARTMENTS WITH THEIR EMPLOYEES.
-- GET THE EMPLOYEES DOES NOT HAVE NO DEPARTMENT.
SELECT E.EMP_ID,E.NAME,D.DEPARTMENT_NAME
FROM EMPLOYEES E
LEFT JOIN DEPARTMENTS D
ON E.DEPARTMENT_ID=D.DEPARTMENT_ID
WHERE D.DEPARTMENT_NAME IS NULL;

-- GET ALL EMPLOYEES DOES NOT HAVE PROJECTS
SELECT E.EMP_ID,E.NAME,P.PROJECT_NAME
FROM EMPLOYEES E
LEFT JOIN PROJECTS P
ON E.EMP_ID=P.EMP_ID
WHERE P.PROJECT_NAME IS NULL;

-- GET ALL EMPLOYEES WITH NO DEPARTMENT

SELECT E.EMP_ID,E.NAME,DEPARTMENT_NAME
FROM EMPLOYEES E
LEFT JOIN DEPARTMENT P
ON E.EMP_ID=D.EMP_ID
WHERE  D.DEPARTMENT_NAME IS NULL;

-- GET EMPLOYEES NAME WITH NO PROJECTS
SELECT E.EMP_ID,E.NAME,PROJECT_NAME
FROM EMPLOYEES E
LEFT JOIN PROJECTS P
ON E.EMP_ID=P.EMP_ID
WHERE PROJECT_NAME IS NULL;

-- GET ALL DEPARTMENTS WITH TOTAL SALARY
SELECT D.DEPARTMENT_NAME,SUM(E.SALARY)  AS TOTAL_SALARY
FROM DEPARTMENTS D
LEFT JOIN EMPLOYEES E ON D.DEPARTMENT_ID=E.DEPARTMENT_ID
GROUP BY D.DEPARTMENT_NAME;



















USE hotel_management;

CREATE TABLE customers (
 customer_id INT PRIMARY KEY,
 customer_name VARCHAR(50) NOT NULL,
 age INT,
 gender VARCHAR(10),
 city VARCHAR(30)
);

INSERT INTO customers VALUES
(1, 'Ravi', 28, 'Male', 'Hyderabad'),
(2, 'Priya', 32, 'Female', 'Vijayawada'),
(3, 'Kiran', 24, 'Male', 'Hyderabad'),
(4, 'Sneha', 29, 'Female', 'Chennai'),
(5, 'Arjun', 35, 'Male', 'Bengaluru'),
(6, 'Divya', 26, 'Female', 'Hyderabad'),
(7, 'Manoj', 41, 'Male', 'Chennai'),
(8, 'Ananya', 30, 'Female', 'Vijayawada'),
(9, 'Suresh', 38, 'Male', 'Bengaluru'),
(10, 'Keerthi', 23, 'Female', 'Hyderabad');

CREATE TABLE rooms (
 room_id INT PRIMARY KEY,
 room_type VARCHAR(30) NOT NULL,
 price_per_day DECIMAL(10,2),
 floor_no INT,
 room_status VARCHAR(20)
);

INSERT INTO rooms VALUES
(101, 'Single', 1500, 1, 'Available'),
(102, 'Double', 2500, 1, 'Booked'),
(103, 'Deluxe', 4000, 2, 'Booked'),
(104, 'Suite', 6500, 3, 'Available'),
(105, 'Double', 2800, 2, 'Available'),
(106, 'Deluxe', 4500, 3, 'Booked'),
(107, 'Suite', 7500, 4, 'Available'),
(108, 'Single', 1800, 1, 'Available'),
(109, 'Deluxe', 5000, 3, 'Booked'),
(110, 'Double', 3000, 2, 'Available');

CREATE TABLE bookings (
 booking_id INT PRIMARY KEY,
 customer_id INT,
 room_id INT,
 check_in_date DATE,
 check_out_date DATE,
 booking_status VARCHAR(20),
 FOREIGN KEY (customer_id)
 REFERENCES customers(customer_id),
 FOREIGN KEY (room_id)
 REFERENCES rooms(room_id)
);

INSERT INTO bookings VALUES
(201, 1, 102, '2026-01-10', '2026-01-12', 'Completed'),
(202, 2, 103, '2026-01-15', '2026-01-18', 'Completed'),
(203, 3, 101, '2026-02-05', '2026-02-07', 'Cancelled'),
(204, 4, 106, '2026-02-10', '2026-02-13', 'Completed'),
(205, 5, 104, '2026-03-01', '2026-03-04', 'Confirmed'),
(206, 1, 105, '2026-03-10', '2026-03-12', 'Completed'),
(207, 6, 102, '2026-03-15', '2026-03-17', 'Confirmed'),
(208, 7, 107, '2026-04-01', '2026-04-05', 'Confirmed'),
(209, 8, 109, '2026-04-05', '2026-04-08', 'Completed'),
(210, 9, 110, '2026-04-10', '2026-04-12', 'Completed'),
(211, 2, 103, '2026-04-15', '2026-04-17', 'Confirmed'),
(212, 4, 106, '2026-04-20', '2026-04-23', 'Completed'),
(213, 10, 108, '2026-05-01', '2026-05-03', 'Cancelled'),
(214, 5, 104, '2026-05-05', '2026-05-09', 'Completed'),
(215, 1, 105, '2026-05-10', '2026-05-12', 'Confirmed');

CREATE TABLE services (
 service_id INT PRIMARY KEY,
 service_name VARCHAR(50) NOT NULL,
 service_charge DECIMAL(10,2)
);

INSERT INTO services VALUES
(1, 'Laundry', 300),
(2, 'Food', 500),
(3, 'Spa', 1500),
(4, 'Airport Pickup', 1000),
(5, 'Room Cleaning', 200),
(6, 'Gym', 400),
(7, 'Swimming Pool', 600);

CREATE TABLE booking_services (
 booking_service_id INT PRIMARY KEY,
 booking_id INT,
 service_id INT,
 quantity INT,
 service_date DATE,
 FOREIGN KEY (booking_id)
 REFERENCES bookings(booking_id),
 FOREIGN KEY (service_id)
 REFERENCES services(service_id)
);

INSERT INTO booking_services VALUES
(1, 201, 1, 2, '2026-01-10'),
(2, 201, 2, 3, '2026-01-11'),
(3, 202, 3, 1, '2026-01-16'),
(4, 204, 2, 2, '2026-02-11'),
(5, 204, 4, 1, '2026-02-10'),
(6, 205, 1, 3, '2026-03-02'),
(7, 206, 2, 4, '2026-03-11'),
(8, 207, 5, 2, '2026-03-16'),
(9, 208, 3, 2, '2026-04-02'),
(10, 209, 4, 1, '2026-04-06'),
(11, 210, 2, 3, '2026-04-11'),
(12, 211, 1, 2, '2026-04-16'),
(13, 212, 5, 4, '2026-04-21'),
(14, 214, 3, 1, '2026-05-06'),
(15, 215, 2, 2, '2026-05-11');


SELECT * FROM customers;
SELECT * FROM rooms;
SELECT * FROM bookings;
SELECT * FROM services;
SELECT * FROM booking_services;

DROP TABLE CUSTOMERS;
DROP TABLE ROOMS;
DROP TABLE BOOKINGS;
DROP TABLE SERVICES;
DROP TABLE BOOKING_SERVICES;

 -- INNER JOIN – 5 Questions
-- Display customer names along with their booking IDs, check-in dates and booking status.

SELECT  C.CUSTOMER_NAME,C.CUSTOMER_ID,B.CHECK_IN_DATE,BOOKING_STATUS,B.BOOKING_ID
FROM CUSTOMERS C
JOIN BOOKINGS  B 
ON C.CUSTOMER_ID=B.CUSTOMER_ID;

-- Display customer names, room IDs, room types and price per day for all bookings.
SELECT C.CUSTOMER_NAME,C.CUSTOMER_ID,R.ROOM_ID,R.ROOM_TYPE,PRICE_PER_DAY
FROM CUSTOMERS C
JOIN BOOKINGS B
ON C.CUSTOMER_ID=B.CUSTOMER_ID
JOIN ROOMS R
ON B.ROOM_ID = R.ROOM_ID;
-- Display booking IDs, service names, service quantities and service charges for every service used.
SELECT B.BOOKING_ID,S.SERVICE_NAME,BS.QUANTITY,S.SERVICE_CHARGE
FROM BOOKINGS B 
JOIN  BOOKING_SERVICES BS
ON B.BOOKING_ID=BS.BOOKING_ID
JOIN SERVICES S
ON BS.SERVICE_ID=S.SERVICE_ID;
-- Display customer names, room types and booking dates for bookings with the status Completed. Sort the results by check-in date in descending order.
   
   SELECT C.CUSTOMER_NAME,R.ROOM_TYPE,B.check_in_date
   FROM CUSTOMERS C
   JOIN BOOKINGS B
   ON C.CUSTOMER_ID=B.CUSTOMER_ID
   JOIN ROOMS R
   ON B.ROOM_ID=R.ROOM_ID
   WHERE B.BOOKING_STATUS='COMPLETED'
   ORDER BY B.CHECK_IN_DATE DESC;
   
   -- Find the total number of bookings made by each customer. Display only customers who have made more than one booking, sorted by booking count in descendingorder.
SELECT
    C.CUSTOMER_NAME,COUNT(B.BOOKING_ID) AS TOTAL_BOOKINGS
FROM CUSTOMERS C
INNER JOIN BOOKINGS B
ON C.CUSTOMER_ID = B.CUSTOMER_ID
GROUP BY C.CUSTOMER_ID, C.CUSTOMER_NAME
HAVING COUNT(B.BOOKING_ID) > 1
ORDER BY TOTAL_BOOKINGS DESC;

-- LEFT JOIN – 5 Questions
-- 1. Display all customers along with their booking IDs. Include customers who have never made a booking.
SELECT C.CUSTOMER_NAME,C.CUSTOMER_ID,B.BOOKING_ID
FROM CUSTOMERS C
LEFT JOIN BOOKINGS B
ON C.CUSTOMER_ID=B.CUSTOMER_ID;

-- Display all rooms along with their booking IDs and booking statuses. Include rooms that have never been booked.
SELECT R.ROOM_TYPE,B.BOOKING_ID,BOOKING_STATUS
FROM ROOMS R
LEFT JOIN BOOKINGS B
ON R.ROOM_ID=B.ROOM_ID;
-- Display all services along with their booking IDs and quantities. Include services that have never been used.
SELECT S.SERVICE_NAME,BS.BOOKING_ID,BS.QUANTITY
FROM SERVICES S
LEFT JOIN BOOKING_SERVICES BS
ON S.SERVICE_ID = BS.SERVICE_ID;
-- Display each customer name and their total number of bookings. Include customers with zero bookings. Sort by booking count in descending order.
-- Display all rooms and their total booking count. Include rooms with zero bookings and display only rooms with fewer than two bookings.









