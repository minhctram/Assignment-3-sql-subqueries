WITH ProductTotals AS (
    SELECT p.ProductID, p.ProductName, AVG(od.UnitPrice) AS AvgPrice, SUM(od.Quantity) AS TotalQty
    FROM [Order Details] od
    JOIN Products p
        ON od.ProductID = p.ProductID
    GROUP BY p.ProductID, p.ProductName
),
TopProducts AS (
    SELECT TOP 5 *
    FROM ProductTotals
    ORDER BY TotalQty DESC
),
CityTotals AS (
    SELECT p.ProductID, c.City, SUM(od.Quantity) AS CityQty
    FROM [Order Details] od
    JOIN Orders o
        ON od.OrderID = o.OrderID
    JOIN Customers c
        ON o.CustomerID = c.CustomerID
    JOIN Products p
        ON od.ProductID = p.ProductID
    GROUP BY p.ProductID, c.City
)
SELECT tp.ProductName, tp.AvgPrice, ct.City AS TopCity, ct.CityQty AS QuantityFromCity
FROM TopProducts tp
JOIN CityTotals ct
    ON tp.ProductID = ct.ProductID
WHERE ct.CityQty = (
    SELECT MAX(c2.CityQty)
    FROM CityTotals c2
    WHERE c2.ProductID = tp.ProductID
)
ORDER BY tp.TotalQty DESC;