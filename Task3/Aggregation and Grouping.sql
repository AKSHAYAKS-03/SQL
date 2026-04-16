SELECT Department, COUNT(*) as TotalEmployees, AVG(Salary) as AvgSalary
FROM Employees
GROUP BY Department;