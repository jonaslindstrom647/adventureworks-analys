


SELECT * FROM Production.ProductCategory
SELECT * FROM Production.ProductSubcategory
SELECT * FROM Production.Product
SELECT * FROM Sales.SalesOrderDetail

SELECT 
    pc.Name as CategoryName,
    ROUND(SUM(s.LineTotal), 2) AS TotalSales

FROM Production.ProductCategory pc
INNER JOIN Production.ProductSubcategory psc ON pc.ProductCategoryID = psc.ProductCategoryID
INNER JOIN Production.Product p ON psc.ProductSubcategoryID = p.ProductSubcategoryID
INNER JOIN Sales.SalesOrderDetail s ON s.ProductID = p.ProductID
GROUP BY pc.Name
ORDER BY TotalSales DESC
