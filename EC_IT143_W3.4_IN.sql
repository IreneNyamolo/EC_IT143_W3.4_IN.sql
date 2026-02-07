/*****************************************************************************************
 Author: Irene Nyamolo
 Course: EC_IT143
 Assignment: W3.4 Adventure Works—Create Answers
 Description: SQL answers to selected AdventureWorks questions.
 Estimated Runtime: Less than 1 minute
*****************************************************************************************/

USE AdventureWorks2022;
GO
-- Q1 Business User Question – Marginal Complexity
-- Original Author: Irene Nyamolo
-- Question: What are the top ten most expensive products based on list price?

SELECT TOP 10
       Name,
       ListPrice
FROM Production.Product
ORDER BY ListPrice DESC;
-- Q2 Business User Question – Marginal Complexity
-- Original Author: Daniel Tshibaka Tshibaka
-- Question: What are the names of all employees in the Sales department?

SELECT
    p.FirstName,
    p.LastName
FROM HumanResources.Employee e
JOIN Person.Person p
    ON e.BusinessEntityID = p.BusinessEntityID
JOIN HumanResources.EmployeeDepartmentHistory edh
    ON e.BusinessEntityID = edh.BusinessEntityID
JOIN HumanResources.Department d
    ON edh.DepartmentID = d.DepartmentID
WHERE d.Name = 'Sales'
  AND edh.EndDate IS NULL;
-- Q3 Business User Question – Moderate Complexity
-- Original Author: Irene Nyamolo
-- Question: Which five products have the lowest net revenue
-- defined as list price minus standard cost?

SELECT TOP 5
       Name,
       ListPrice,
       StandardCost,
       (ListPrice - StandardCost) AS NetRevenue
FROM Production.Product
ORDER BY NetRevenue ASC;
-- Q4 Business User Question – Marginal Complexity
-- Original Author: Titelive Lumbuenadio Luzolawo
-- Question: What are the five lowest standard cost products?

SELECT TOP 5
       Name,
       StandardCost
FROM Production.Product
ORDER BY StandardCost ASC;
-- Q5 Business User Question – Moderate Complexity
-- Original Author: Justice Yaw Zigah
-- Question: Which five bike subcategories generated the highest total sales revenue?

SELECT TOP 5
       ps.Name AS Subcategory,
       SUM(sod.LineTotal) AS TotalRevenue
FROM Sales.SalesOrderDetail sod
JOIN Production.Product p
    ON sod.ProductID = p.ProductID
JOIN Production.ProductSubcategory ps
    ON p.ProductSubcategoryID = ps.ProductSubcategoryID
GROUP BY ps.Name
ORDER BY TotalRevenue DESC;
-- Q6 Business User Question – Increased Complexity
-- Original Author: Sifundo Maphosa
-- Question: Sales performance by product category during 2012 by quarter.

SELECT
    pc.Name AS Category,
    DATEPART(QUARTER, soh.OrderDate) AS Quarter,
    SUM(sod.LineTotal) AS TotalRevenue,
    SUM(sod.OrderQty) AS UnitsSold
FROM Sales.SalesOrderHeader soh
JOIN Sales.SalesOrderDetail sod
    ON soh.SalesOrderID = sod.SalesOrderID
JOIN Production.Product p
    ON sod.ProductID = p.ProductID
JOIN Production.ProductSubcategory ps
    ON p.ProductSubcategoryID = ps.ProductSubcategoryID
JOIN Production.ProductCategory pc
    ON ps.ProductCategoryID = pc.ProductCategoryID
WHERE YEAR(soh.OrderDate) = 2012
GROUP BY pc.Name, DATEPART(QUARTER, soh.OrderDate)
ORDER BY Category, Quarter;
-- Q7 Metadata Question
-- Original Author: Titelive Lumbuenadio Luzolawo
-- Question: What tables have a column named ProductID?

SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE COLUMN_NAME = 'ProductID';
-- Q8 Metadata Question
-- Original Author: Sifundo Maphosa
-- Question: Which columns store phone number data?

SELECT
    TABLE_SCHEMA,
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE COLUMN_NAME LIKE '%phone%';