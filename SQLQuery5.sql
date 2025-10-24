SELECT City
FROM Customers
GROUP BY City
HAVING COUNT(CustomerID) >= 2;