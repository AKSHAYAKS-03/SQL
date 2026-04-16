SHOW DATABASES;
USE company;



select * from Orders;


update Orders set OrderDate = '2026-04-15' where OrderId = 2; 
update Orders set OrderDate = '2026-04-10' where OrderId = 5; 
update Orders set OrderDate = '2026-04-18' where OrderId = 9; 






CREATE PROCEDURE GetSales(
    IN start_date DATE,
    IN end_date DATE
)
BEGIN
    SELECT 
        EmployeeId,
        SUM(Amount) AS TotalSales
    FROM Orders
    WHERE OrderDate BETWEEN start_date AND end_date
    GROUP BY EmployeeId;
END;


CALL GetSales('2026-04-10', '2026-04-15');




CREATE FUNCTION GetBonus(salary INT)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN salary * 0.10;
END;

SELECT 
    Name,
    Salary,
    GetBonus(Salary) AS Bonus
FROM Employees;




CREATE FUNCTION GetDiscount(amount INT)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN amount * 0.05;
END;

SELECT 
    OrderId,
    Amount,
    GetDiscount(Amount) AS Discount
FROM Orders;

