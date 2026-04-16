SELECT date('now');        -- current date
SELECT datetime('now');    -- date + time
SELECT time('now');        -- only time


SELECT date('now', '+5 days');   -- 5 days add
SELECT date('now', '-3 days');   -- 3 days subtract
SELECT date('now', '+1 month');  -- 1 month add

SELECT julianday('now') - julianday('2024-04-01') AS DaysDifference;

--julianday = YYDDD (e.g., 26050 for Feb 19, 2026)  
SELECT *
FROM Orders
WHERE OrderDate >= date('now', '-30 days');


SELECT 
    OrderId,
    strftime('%d-%m-%Y', OrderDate) AS FormattedDate
FROM Orders;






-- MySQL


SELECT CURRENT_DATE;
SELECT NOW();


SELECT DATE_ADD(CURDATE(), INTERVAL 5 DAY);

SELECT DATEDIFF(CURDATE(), '2024-04-01');

SELECT *
FROM Orders
WHERE OrderDate >= DATE_SUB(CURDATE(), INTERVAL 30 DAY);

SELECT DATE_FORMAT(OrderDate, '%d-%m-%Y') FROM Orders;
