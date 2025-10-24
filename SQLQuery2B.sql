SELECT c.City AS CustomerCity, e.City AS EmployeeCity
FROM Customers c
LEFT JOIN Employees e
	ON c.City = e.City
WHERE e.City IS NULL
ORDER BY c.City ASC;