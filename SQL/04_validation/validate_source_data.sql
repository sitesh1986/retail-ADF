
USE RetailSourceDB;
GO

-- Validate source tables and row counts

SELECT 'Categories' AS TableName, COUNT(*) AS TotalRows
FROM dbo.Categories

UNION ALL
SELECT 'Products', COUNT(*) FROM dbo.Products

UNION ALL
SELECT 'Customers', COUNT(*) FROM dbo.Customers

UNION ALL
SELECT 'Stores', COUNT(*) FROM dbo.Stores

UNION ALL
SELECT 'Orders', COUNT(*) FROM dbo.Orders

UNION ALL
SELECT 'OrderDetails', COUNT(*) FROM dbo.OrderDetails;
