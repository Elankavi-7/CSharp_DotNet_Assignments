USE CustomerOrderTracking;
GO

SELECT
    C.CustomerName,
    COUNT(O.OrderID) AS TotalOrders,
    ISNULL(SUM(O.Amount), 0) AS TotalAmountSpent
FROM Customers C
LEFT JOIN Orders O
    ON C.CustomerID = O.CustomerID
GROUP BY
    C.CustomerID,
    C.CustomerName;
GO