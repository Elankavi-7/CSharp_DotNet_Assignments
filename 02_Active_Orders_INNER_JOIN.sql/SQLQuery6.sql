USE CustomerOrderTracking;
GO

SELECT
    C.CustomerID,
    C.CustomerName,
    C.City
FROM Customers C
LEFT JOIN Orders O
    ON C.CustomerID = O.CustomerID
WHERE O.OrderID IS NULL;
GO