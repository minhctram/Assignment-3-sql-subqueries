SELECT c.City, SUM(od.Quantity) AS TotalProductsOrderedByCity
FROM Customers c
JOIN Orders o
	ON c.CustomerID = o.CustomerID
JOIN [Order Details] od
	ON o.OrderID = od.OrderID
GROUP BY c.City
ORDER BY c.City;