SELECT DISTINCT e.City
FROM Employees e
LEFT JOIN Customers c
    ON e.City = c.City
LEFT JOIN Orders o
    ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;