-- more than avg total Employee-wise total order amount calculate pannitu


WITH TotalOrders AS (
    SELECT 
        EmployeeId,
        SUM(Amount) AS TotalAmount
    FROM Orders
    GROUP BY EmployeeId
),
AvgAmount AS (
    SELECT AVG(TotalAmount) AS AvgTotal
    FROM TotalOrders
)
SELECT 
    e.Name,
    t.TotalAmount
FROM TotalOrders t
JOIN Employees e ON e.Id = t.EmployeeId
WHERE t.TotalAmount > (SELECT AvgTotal FROM AvgAmount);



select * from Employees;


ALTER TABLE Employees ADD COLUMN ManagerId INTEGER;

UPDATE Employees SET ManagerId = NULL WHERE Id = 1; -- CEO
UPDATE Employees SET ManagerId = 1 WHERE Id IN (2,3);
UPDATE Employees SET ManagerId = 2 WHERE Id IN (4,5);
UPDATE Employees SET ManagerId = 3 WHERE Id IN (6,7);

WITH RECURSIVE OrgChart AS (
    -- Base case (top manager)
    SELECT Id, Name, ManagerId, 0 AS Level
    FROM Employees
    WHERE ManagerId IS NULL

    UNION ALL

    -- Recursive part
    SELECT e.Id, e.Name, e.ManagerId, o.Level + 1
    FROM Employees e
    JOIN OrgChart o
    ON e.ManagerId = o.Id
)
SELECT * FROM OrgChart;

