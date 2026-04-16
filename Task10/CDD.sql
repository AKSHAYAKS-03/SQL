CREATE DATABASE ecommerce;
USE ecommerce;

CREATE TABLE Customers (
    CustomerId INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(50),
    Email VARCHAR(100) UNIQUE
);

CREATE TABLE Products (
    ProductId INT PRIMARY KEY AUTO_INCREMENT,
    ProductName VARCHAR(100),
    Price INT,
    Stock INT
);

CREATE TABLE Orders (
    OrderId INT PRIMARY KEY AUTO_INCREMENT,
    CustomerId INT,
    OrderDate DATE,
    FOREIGN KEY (CustomerId) REFERENCES Customers(CustomerId)
);

CREATE TABLE OrderDetails (
    OrderDetailId INT PRIMARY KEY AUTO_INCREMENT,
    OrderId INT,
    ProductId INT,
    Quantity INT,
    FOREIGN KEY (OrderId) REFERENCES Orders(OrderId),
    FOREIGN KEY (ProductId) REFERENCES Products(ProductId)
);



INSERT INTO Customers (Name, Email) VALUES
('Priya','priya@mail.com'),
('Arjun','arjun@mail.com'),
('Meena','meena@mail.com'),
('Ravi','ravi@mail.com'),
('Harvar','harvar@mail.com'),
('Dooffyy','dooffyy@mail.com'),
('Sita','sita@mail.com'),
('Rahul','rahul@mail.com'),
('Anita','anita@mail.com'),
('Vikram','vikram@mail.com');



INSERT INTO Products (ProductName, Price, Stock) VALUES
('Tablet',30000,15),
('Headphones',5000,50),
('Smartwatch',10000,25),
('Laptop',60000,10),
('Camera',25000,20);


INSERT INTO Orders (CustomerId, OrderDate) VALUES
(1,'2026-04-15'),
(2,'2026-04-16'),
(3,'2026-04-17'),
(4,'2026-04-18'),
(5,'2026-04-19'),
(6,'2026-04-20'),
(7,'2026-04-21'),
(8,'2026-04-22'),
(9,'2026-04-23'),
(10,'2026-04-24');

INSERT INTO OrderDetails (OrderId, ProductId, Quantity) VALUES
(1,2,1),
(2,3,2),
(3,1,1),
(3,4,1),
(4,5,3),
(5,6,2),
(6,2,1),
(7,3,1),
(8,4,2),
(9,5,1),
(10,1,1);



select * from Customers;
select * from Products;
select * from Orders;
select * from OrderDetails;

CREATE INDEX idx_product ON OrderDetails(ProductId);
CREATE INDEX idx_customer ON Orders(CustomerId);



CREATE TRIGGER UpdateStock
AFTER INSERT ON OrderDetails
FOR EACH ROW
BEGIN
    UPDATE Products
    SET Stock = Stock - NEW.Quantity
    WHERE ProductId = NEW.ProductId;
END;




START TRANSACTION;

INSERT INTO Orders (CustomerId, OrderDate)
VALUES (2, '2026-04-16');

INSERT INTO OrderDetails (OrderId, ProductId, Quantity)
VALUES (2, 2, 1);

COMMIT;

ROLLBACK;



CREATE VIEW OrderSummary AS
SELECT 
    o.OrderId,
    c.Name,
    p.ProductName,
    od.Quantity,
    p.Price
FROM Orders o
JOIN Customers c ON o.CustomerId = c.CustomerId
JOIN OrderDetails od ON o.OrderId = od.OrderId
JOIN Products p ON od.ProductId = p.ProductId;

SELECT * FROM OrderSummary;


SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM OrderDetails;
SELECT * FROM OrderSummary;





