SELECT * FROM Sales.SalesTerritory
SELECT * FROM Sales.SalesOrderHeader
SELECT * FROM Sales.Customer
SELECT * FROM Sales.Store

SELECT 
    t.Name AS Region,
    CASE 
        WHEN c.StoreID IS NOT NULL THEN 'Store' 
        ELSE 'Individual' 
    END AS CustomerType,
    SUM(s.SubTotal) / COUNT(s.SalesOrderID) AS AvgOrderValue
FROM Sales.SalesTerritory t
INNER JOIN Sales.SalesOrderHeader s ON t.TerritoryID = s.TerritoryID
INNER JOIN Sales.Customer c ON s.CustomerID = c.CustomerID
LEFT JOIN Sales.Store str ON c.StoreID = str.BusinessEntityID
GROUP BY 
    t.Name, 
    CASE WHEN c.StoreID IS NOT NULL THEN 'Store' ELSE 'Individual' END
ORDER BY AvgOrderValue DESC