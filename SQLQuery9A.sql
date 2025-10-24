SELECT DISTINCT City
FROM Employees
WHERE City NOT IN (
    SELECT DISTINCT c.City
    FROM Customers c
    JOIN Orders o
        ON c.CustomerID = o.CustomerID
);