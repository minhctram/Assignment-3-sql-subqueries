WITH EmployeeCityOrders AS (
    SELECT e.City AS EmployeeCity, COUNT(o.OrderID) AS NumOrders
    FROM Employees e
    JOIN Orders o
        ON e.EmployeeID = o.EmployeeID
    GROUP BY e.City
),
TopEmployeeCity AS (
    SELECT TOP 1 EmployeeCity, NumOrders
    FROM EmployeeCityOrders
    ORDER BY NumOrders DESC
),
CustomerCityQuantities AS (
    SELECT c.City AS CustomerCity, SUM(od.Quantity) AS TotalQuantity
    FROM Customers c
    JOIN Orders o
        ON c.CustomerID = o.CustomerID
    JOIN [Order Details] od
        ON o.OrderID = od.OrderID
    GROUP BY c.City
),
TopCustomerCity AS (
    SELECT TOP 1 CustomerCity, TotalQuantity
    FROM CustomerCityQuantities
    ORDER BY TotalQuantity DESC
)
SELECT e.EmployeeCity, c.CustomerCity, e.NumOrders, c.TotalQuantity
FROM TopEmployeeCity e
CROSS JOIN TopCustomerCity c;