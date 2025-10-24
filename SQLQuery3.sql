SELECT p.ProductID, p.ProductName, SUM(od.Quantity) AS TotalOrderQuantities
FROM Products p
JOIN [Order Details] od
	ON p.ProductID = od.ProductID
GROUP BY p.ProductID, p.ProductName;