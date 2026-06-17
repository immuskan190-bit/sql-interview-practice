-- Employees per Department

SELECT d.dept_name,
       COUNT(e.emp_id) AS total_employees
FROM Employees e
JOIN Departments d
ON e.dept_id = d.dept_id
GROUP BY d.dept_name;

-- Top 3 Salaries

SELECT *
FROM
(
 SELECT emp_name,
        salary,
        DENSE_RANK() OVER(ORDER BY salary DESC) rnk
 FROM Employees
) x
WHERE rnk <= 3;

-- Employees Above Average Salary

SELECT *
FROM Employees
WHERE salary >
(
 SELECT AVG(salary)
 FROM Employees
);
