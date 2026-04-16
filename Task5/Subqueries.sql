SELECT Name, Department 
FROM Employees e1
WHERE Salary > (
    SELECT AVG(Salary) 
    FROM Employees e2
    WHERE e2.Department = e1.Department
)
ORDER BY Department, Name;

SELECT 
    Name,
    Department,
    Salary,
    (
    SELECT MAX(Salary) 
    FROM Employees e3
    WHERE e3.Department = Employees.Department
    ) AS MaximumSalary
FROM Employees;

--Non-Correlated Subquery
SELECT Name, Salary
FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees);

-- Correlated Subquery
SELECT Name, Department, Salary
FROM Employees e1
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees e2
    WHERE e2.Department = e1.Department
);


-- Non-correlated = one time calculation
-- Correlated = row-by-row calculation