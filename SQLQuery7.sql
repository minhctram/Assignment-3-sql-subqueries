SELECT DISTINCT  c.CustomerID, c.CompanyName, c.City AS CustomerCity, o.ShipCity AS ShippingCity
FROM Customers c
JOIN Orders o
    ON c.CustomerID = o.CustomerID
WHERE c.City <> o.ShipCity;