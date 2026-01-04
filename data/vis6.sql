
SELECT * FROM Sales.SalesTerritory
SELECT * FROM Sales.SalesOrderHeader
SELECT * FROM Sales.Customer


SELECT 
    t.Name AS Region,
    SUM(s.SubTotal) AS TotalSales,
    COUNT(DISTINCT s.CustomerID) AS CustomerCount
FROM Sales.SalesTerritory t
INNER JOIN Sales.SalesOrderHeader s ON t.TerritoryID = s.TerritoryID
GROUP BY t.Name
ORDER BY TotalSales DESC