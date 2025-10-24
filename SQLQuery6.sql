SELECT City
FROM Customers c
JOIN Orders o
	ON c.CustomerID = o.CustomerID
JOIN [Order Details] od
	ON o.OrderID = od.OrderID
GROUP BY City
HAVING COUNT(DISTINCT ProductID) >=  2;