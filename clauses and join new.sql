select distinct salary from Employee;

/*alias*/

select age as Employee_Age,salary as Employee_Salary from Employee;

/* where clause& operator */

select * from Employee where salary>50000 and hire_date<'2016-01-01';

update Employee set designation='Data Scientist' where designation is null or designation='';

/*sorting and grouping*/
/*odred by*/

SELECT * FROM Employee
ORDER BY department_id ASC, salary DESC;

/*limit*/

SELECT * FROM Employee 
WHERE YEAR(hire_date) = 2018 
ORDER BY hire_date
LIMIT 5;

/*Aggregate Functions*/


SELECT SUM(e.salary) AS Total_Finance_Salary
FROM Employee
JOIN Departments d ON e.department_id = d.department_id
WHERE d.department_name = 'Finance';

SELECT MIN(age) AS Minimum_Age FROM Employee;

/*GROUP BY*/

SELECT location_id, MAX(salary) AS Max_Salary 
FROM Employee 
GROUP BY location_id;

SELECT designation, AVG(salary) AS Avg_Salary 
FROM Employee
WHERE designation LIKE '%Analyst%' 
GROUP BY designation;

/*having*/


SELECT department_id, COUNT(employee_id) AS Total_Employees 
FROM Employee
GROUP BY department_id 
HAVING COUNT(employee_id) < 3;


SELECT location_id, AVG(age) AS Avg_Age 
FROM Employee
WHERE gender = 'F' 
GROUP BY location_id 
HAVING AVG(age) < 30;

/*joins*/

/*inner join*/

SELECT e.employee_name, e.designation, d.department_name 
FROM Employee e 
INNER JOIN Departments d ON e.department_id = d.department_id;

/*left join*/

SELECT d.department_name, COUNT(e.employee_id) AS Total_Employees 
FROM Departments d 
LEFT JOIN Employee e ON d.department_id = e.department_id 
GROUP BY d.department_id, d.department_name;

/*right join*/

SELECT l.location, e.employee_name 
FROM Employee e 
RIGHT JOIN Location l ON e.location_id = l.location_id;