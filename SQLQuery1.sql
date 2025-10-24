SELECT DISTINCT e.City
FROM Customers c
JOIN Employees e
	ON C.City = e.City
ORDER BY City ASC;