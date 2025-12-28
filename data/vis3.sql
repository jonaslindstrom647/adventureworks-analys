SELECT * FROM Sales.SalesOrderHeader


SELECT 
    FORMAT(OrderDate, 'yyyy-MM') AS OrderMonth, 
    SUM(SubTotal) AS MonthlySales
FROM Sales.SalesOrderHeader
GROUP BY FORMAT(OrderDate, 'yyyy-MM')
ORDER BY OrderMonth ASC