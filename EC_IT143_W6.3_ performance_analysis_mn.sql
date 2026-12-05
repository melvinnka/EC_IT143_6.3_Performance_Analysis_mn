/******************************************************************************
NAME: w6_performance_analysis
PURPOSE: Performance Analysis, Execution Plans and Missing Indexes
AUTHOR: Melvin Nkandu
******************************************************************************/
 
-- USED AdventureWorks;

 
/* ==========================================================
QUERY 1 - BEFORE INDEX
========================================================== */
 
SELECT *
FROM Person.Person
WHERE LastName = 'Smith';
GO
 
/* Created Recommended Index */
 
CREATE NONCLUSTERED INDEX IX_Person_LastName
ON Person.Person (LastName);
GO
 
/* QUERY 1 - AFTER INDEX */
 
SELECT *
FROM Person.Person
WHERE LastName = 'Smith';
GO
 
/* ==========================================================
QUERY 2 - BEFORE INDEX
========================================================== */
 
SELECT *
FROM Production.Product
WHERE Color = 'Black';
GO
 
/* Created Recommended Index */
 
CREATE NONCLUSTERED INDEX IX_Product_Color
ON Production.Product (Color);
GO
 
/* QUERY 2 - AFTER INDEX */
 
SELECT *
FROM Production.Product
WHERE Color = 'Black';
GO