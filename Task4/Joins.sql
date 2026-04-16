CREATE TABLE Orders (
    OrderId INTEGER PRIMARY KEY,
    EmployeeId INTEGER,
    Amount INTEGER,
    OrderDate TEXT DEFAULT (date('now')),
    FOREIGN KEY (EmployeeId) REFERENCES Employees(Id)
);

INSERT INTO Orders (EmployeeId, Amount) VALUES
(1, 1000),
(2, 2000),
(3, 1500),
(4, 3000),
(5, 2500),
(6, 1800),
(7, 2200),
(8, 2700),
(9, 3200),
(10, 2900);

SELECT e.Name, o.Amount
FROM Employees e
INNER JOIN Orders o
ON e.Id = o.EmployeeId;

SELECT e.Name, o.Amount ,o.OrderDate
FROM Employees e
LEFT JOIN Orders o
ON e.Id = o.EmployeeId;

drop TABLE Orders