# DQL – SELECT Fundamentals in MySQL

## 1. Introduction to DQL

DQL stands for **Data Query Language**. It is used to retrieve and fetch data from database tables.

DQL helps users access specific information stored in a database without modifying the existing records.

The primary command used in DQL is:

- `SELECT`

## 2. What is the SELECT Statement?

The `SELECT` statement is used to retrieve data from one or more tables in a database.

### Syntax

```sql
SELECT column1, column2, ...
FROM table_name;
```

To retrieve all columns:

```sql
SELECT * FROM table_name;
```

## 3. Creating a Database and Sample Table

```sql
CREATE DATABASE company_db;

USE company_db;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    city VARCHAR(50)
);
```

## 4. Inserting Sample Records

```sql
INSERT INTO employees VALUES
(1, 'Rahul', 'IT', 45000, 'Hyderabad'),
(2, 'Priya', 'HR', 35000, 'Warangal'),
(3, 'Arjun', 'IT', 55000, 'Hyderabad'),
(4, 'Sneha', 'Finance', 40000, 'Chennai'),
(5, 'Kiran', 'Sales', 30000, 'Bangalore'),
(6, 'Ananya', 'HR', 50000, 'Hyderabad'),
(7, 'Vikram', 'IT', 60000, 'Pune'),
(8, 'Meena', 'Finance', 42000, 'Chennai');
```

## 5. SELECT All Columns

The `SELECT *` statement retrieves all columns and records from a table.

```sql
SELECT * FROM employees;
```

## 6. SELECT Specific Columns

We can retrieve only the required columns instead of fetching the entire table.

```sql
SELECT emp_name, salary
FROM employees;
```

## 7. SELECT DISTINCT

The `DISTINCT` keyword removes duplicate values from the result.

```sql
SELECT DISTINCT department
FROM employees;
```

Example:

```sql
SELECT DISTINCT city
FROM employees;
```

## 8. SELECT with WHERE Clause

The `WHERE` clause filters records based on a specified condition.

```sql
SELECT *
FROM employees
WHERE department = 'IT';
```

Example:

```sql
SELECT *
FROM employees
WHERE salary > 40000;
```

## 9. SELECT with AND Operator

The `AND` operator returns records when all specified conditions are true.

```sql
SELECT *
FROM employees
WHERE department = 'IT'
AND salary > 50000;
```

## 10. SELECT with OR Operator

The `OR` operator returns records when at least one specified condition is true.

```sql
SELECT *
FROM employees
WHERE department = 'HR'
OR department = 'Finance';
```

## 11. SELECT with NOT Operator

The `NOT` operator excludes records matching a specified condition.

```sql
SELECT *
FROM employees
WHERE NOT department = 'IT';
```

## 12. SELECT with ORDER BY

The `ORDER BY` clause sorts the result in ascending or descending order.

### Ascending Order

```sql
SELECT *
FROM employees
ORDER BY salary ASC;
```

### Descending Order

```sql
SELECT *
FROM employees
ORDER BY salary DESC;
```

## 13. SELECT with LIMIT

The `LIMIT` clause restricts the number of records returned.

```sql
SELECT *
FROM employees
LIMIT 5;
```

Example:

```sql
SELECT *
FROM employees
ORDER BY salary DESC
LIMIT 3;
```

## 14. SELECT with BETWEEN

The `BETWEEN` operator selects values within a specified range, including both boundary values.

```sql
SELECT *
FROM employees
WHERE salary BETWEEN 35000 AND 50000;
```

## 15. SELECT with IN

The `IN` operator checks whether a value matches any value in a specified list.

```sql
SELECT *
FROM employees
WHERE department IN ('IT', 'HR');
```

## 16. SELECT with LIKE

The `LIKE` operator searches for a specified pattern.

- `%` represents zero or more characters.
- `_` represents exactly one character.

Example 1: Names starting with 'A'.

```sql
SELECT *
FROM employees
WHERE emp_name LIKE 'A%';
```

Example 2: Names ending with 'a'.

```sql
SELECT *
FROM employees
WHERE emp_name LIKE '%a';
```

## 17. SELECT with Aliases

Aliases provide temporary alternative names for columns in query results.

```sql
SELECT
    emp_name AS Employee_Name,
    salary AS Monthly_Salary
FROM employees;
```

## 18. SELECT with Aggregate Functions

Aggregate functions perform calculations on multiple records and return a single result.

### COUNT()

Counts the number of records.

```sql
SELECT COUNT(*) AS Total_Employees
FROM employees;
```

### SUM()

Calculates the total salary.

```sql
SELECT SUM(salary) AS Total_Salary
FROM employees;
```

### AVG()

Calculates the average salary.

```sql
SELECT AVG(salary) AS Average_Salary
FROM employees;
```

### MAX()

Returns the highest salary.

```sql
SELECT MAX(salary) AS Highest_Salary
FROM employees;
```

### MIN()

Returns the lowest salary.

```sql
SELECT MIN(salary) AS Lowest_Salary
FROM employees;
```

## 19. SELECT with GROUP BY

The `GROUP BY` clause groups records having the same values in specified columns.

```sql
SELECT department, COUNT(*) AS Total_Employees
FROM employees
GROUP BY department;
```

Example: Average salary by department.

```sql
SELECT department, AVG(salary) AS Average_Salary
FROM employees
GROUP BY department;
```

## 20. SELECT with HAVING

The `HAVING` clause filters grouped results based on aggregate conditions.

```sql
SELECT department, AVG(salary) AS Average_Salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 40000;
```

## 21. Difference Between WHERE and HAVING

| WHERE | HAVING |
|---|---|
| Filters individual rows | Filters groups |
| Used before GROUP BY | Used after GROUP BY |
| Generally used without aggregate conditions | Commonly used with aggregate functions |

## 22. Important SELECT Query Examples

### Query 1: Find employees earning more than 40000.

```sql
SELECT *
FROM employees
WHERE salary > 40000;
```

### Query 2: Find employees working in Hyderabad.

```sql
SELECT *
FROM employees
WHERE city = 'Hyderabad';
```

### Query 3: Display employees in descending salary order.

```sql
SELECT *
FROM employees
ORDER BY salary DESC;
```

### Query 4: Find the second-highest distinct salary.

```sql
SELECT DISTINCT salary
FROM employees
ORDER BY salary DESC
LIMIT 1 OFFSET 1;
```

### Query 5: Count employees in each department.

```sql
SELECT department, COUNT(*) AS Employee_Count
FROM employees
GROUP BY department;
```

## 23. Important Points to Remember

- DQL is used to retrieve data from database tables.
- SELECT is the primary DQL command.
- SELECT * retrieves all columns.
- DISTINCT eliminates duplicate values.
- WHERE filters individual records.
- ORDER BY sorts the result.
- LIMIT restricts the number of returned rows.
- GROUP BY groups records.
- HAVING filters grouped results.
- Aggregate functions perform calculations on records.

## 24. Conclusion

DQL and the SELECT statement are fundamental concepts in MySQL. They help developers retrieve, filter, sort, group, and analyze database records.

A strong understanding of SELECT queries is essential for learning advanced SQL concepts such as Joins, Subqueries, CTEs, and Window Functions.

