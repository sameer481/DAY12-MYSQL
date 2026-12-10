
-- DQL - SELECT FUNDAMENTALS
-- Database: company_db

USE company_db;

-- 1. Display all employees
SELECT * FROM employees;

-- 2. Display specific columns
SELECT emp_name, salary FROM employees;

-- 3. Display unique departments
SELECT DISTINCT department FROM employees;

-- 4. Employees with salary greater than 40000
SELECT * FROM employees WHERE salary > 40000;

-- 5. Employees from Hyderabad
SELECT * FROM employees WHERE city = 'Hyderabad';

-- 6. Employees from IT department earning above 50000
SELECT * FROM employees
WHERE department = 'IT' AND salary > 50000;

-- 7. Employees from HR or Finance
SELECT * FROM employees
WHERE department IN ('HR', 'Finance');

-- 8. Salary between 35000 and 50000
SELECT * FROM employees
WHERE salary BETWEEN 35000 AND 50000;

-- 9. Names starting with A
SELECT * FROM employees
WHERE emp_name LIKE 'A%';

-- 10. Sort employees by salary
SELECT * FROM employees
ORDER BY salary DESC;

-- 11. Display top 3 highest-paid employees
SELECT * FROM employees
ORDER BY salary DESC
LIMIT 3;

-- 12. Count total employees
SELECT COUNT(*) AS total_employees
FROM employees;

-- 13. Find average salary
SELECT AVG(salary) AS average_salary
FROM employees;

-- 14. Find highest salary
SELECT MAX(salary) AS highest_salary
FROM employees;

-- 15. Find lowest salary
SELECT MIN(salary) AS lowest_salary
FROM employees;

-- 16. Count employees by department
SELECT department, COUNT(*) AS total_employees
FROM employees
GROUP BY department;

-- 17. Average salary by department
SELECT department, AVG(salary) AS average_salary
FROM employees
GROUP BY department;

-- 18. Departments with average salary above 40000
SELECT department, AVG(salary) AS average_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 40000;

-- 19. Second-highest distinct salary
SELECT DISTINCT salary
FROM employees
ORDER BY salary DESC
LIMIT 1 OFFSET 1;
