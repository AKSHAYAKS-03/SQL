CREATE TABLE Employees (
    Id INTEGER PRIMARY KEY,
    Name TEXT,
    Department TEXT,
    Salary INTEGER
);

INSERT INTO Employees (Name, Department, Salary) VALUES
('Rapunzel', 'IT', 50000),
('Elsa', 'Sales', 40000),
('Anna', 'HR', 45000),
('Moana', 'IT', 60000),
('Ariel', 'Marketing', 42000),
('Jasmine', 'Sales', 47000),
('Belle', 'HR', 38000),
('Cinderella', 'IT', 50000),
('Tiana', 'Finance', 55000),
('Mulan', 'Marketing', 42000),
('Merida', 'HR', 43000),
('Pocahontas', 'IT', 45000);


SELECT * FROM Employees;

drop TABLE Employees;