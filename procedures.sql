CREATE DATABASE Procedures;
USE Procedures;
CREATE TABLE employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT
);
INSERT INTO employee VALUES
(101, 'Arun', 'HR', 25000),
(102, 'Bala', 'IT', 45000),
(103, 'Charan', 'Finance', 35000),
(104, 'Deepak', 'IT', 60000),
(105, 'Ezhil', 'HR', 28000),
(106, 'Farhan', 'Finance', 55000),
(107, 'Gokul', 'IT', 30000),
(108, 'Hari', 'Marketing', 40000),
(109, 'Imran', 'HR', 50000),
(110, 'Jeeva', 'Marketing', 20000);

#1. Create a procedure to display all employees.
DELIMITER //
CREATE PROCEDURE displayemployees()
BEGIN
SELECT * FROM employee;
END //
DELIMITER ;
CALL displayemployees();

#2. Create a procedure to display employees from a given department.
DELIMITER //
CREATE PROCEDURE displaygivendept( IN deptname VARCHAR(20))
BEGIN
SELECT * FROM employee 
WHERE department = deptname;
END//
DELIMITER ;
CALL displaygivendept('IT');

#3. Create a procedure to find employees 
#whose salary is greater than a given amount.
DELIMITER //
CREATE PROCEDURE displaysalarygreater(IN sal INT)
BEGIN
SELECT * FROM employee
WHERE salary > sal;
END//
DELIMITER ;
CALL displaysalarygreater(40000);

#4. Create a procedure to update an employee salary.
DELIMITER //
CREATE PROCEDURE salaryupdate(IN id INT,IN sal INT)
BEGIN
UPDATE employee 
SET salary = sal
WHERE emp_id = id;
END //
DELIMITER ;
CALL salaryupdate(102,55000);

#5. Create a procedure to delete an employee using emp_id.
DELIMITER //
CREATE PROCEDURE employeedelete(IN id INT)
BEGIN
DELETE FROM employee
WHERE emp_id = id;
END //
DELIMITER ;
CALL employeedelete(101);

#6. Create a procedure to count employees in a given department.
DELIMITER //
CREATE PROCEDURE countdeptemployee(IN dept VARCHAR(20))
BEGIN
SELECT COUNT(*) FROM employee
WHERE department = dept;
END //
DELIMITER ;
CALL countdeptemployee('IT');

#7. Create a procedure using IF-ELSE to classify salary as High, Medium or Low.
DELIMITER //
CREATE PROCEDURE classifysalary(IN id INT)
BEGIN
DECLARE sal INT;
SELECT salary INTO sal
FROM employee 
WHERE emp_id = id;
IF sal > 50000 THEN
SELECT "HIGH" AS salarycategory;
ELSEIF sal > 30000 THEN 
SELECT "MEDIUM" AS salaraycategory;
ELSE 
SELECT "LOW" AS category;
END IF;
END //
DELIMITER ;
CALL classifysalary(102);

#8. Create a procedure using OUT to return an employees salary.
DELIMITER //
CREATE PROCEDURE GetSalary(IN id INT, OUT sal INT)
BEGIN
SELECT salary INTO sal
FROM employee
WHERE emp_id = id;
END //
DELIMITER ;
CALL GetSalary(102, @sals);
SELECT @sals; 	

#9. Create a procedure to calculate the total salary of all employees.
DELIMITER //
CREATE PROCEDURE TotalSalary()
BEGIN
SELECT SUM(salary) AS Total_Salary
FROM employee;
END //
DELIMITER ;
CALL TotalSalary();

#10. Create a procedure using a WHILE loop to print numbers from 1 to 20.
DELIMITER //
CREATE PROCEDURE PrintNumbers()
BEGIN
DECLARE i INT DEFAULT 1;
WHILE i <= 20 DO
SELECT i;
SET i = i + 1;
END WHILE;
END //
DELIMITER ;
CALL PrintNumbers();



