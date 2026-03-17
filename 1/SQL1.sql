SELECT
    CountryName,
    Continent
FROM Application.Countries
ORDER BY Continent DESC;


SELECT DISTINCT
    SupplierID
FROM Purchasing.SupplierTransactions
ORDER BY SupplierID DESC;


SELECT 
    StockItemName,
    [Size],
    SupplierID,
    UnitPrice,
    RecommendedRetailPrice
FROM Warehouse.StockItems
ORDER BY SupplierID DESC, RecommendedRetailPrice DESC;


SELECT
    SupplierID,
    SupplierName,
    PhoneNumber,
    WebsiteURL AS WebsiteAddress
FROM Purchasing.Suppliers
ORDER BY SupplierName DESC;


SELECT CONCAT('ID:',' ', SupplierID, ' ', 'Postal Code:', ' ', PostalPostalCode, ' ', 'Name:', ' ', SupplierName)
AS [Vendor Info]
FROM Purchasing.Suppliers
ORDER BY [Vendor Info] DESC;


SELECT
    StockItemName,
    UnitPrice,
    RecommendedRetailPrice * (1+0.13) AS RecommendedRetailPrice
FROM Warehouse.StockItems
ORDER BY RecommendedRetailPrice DESC;


SELECT TOP 100 
    OrderLineID,
    Quantity,
    UnitPrice,
    TaxRate,
    Quantity * UnitPrice * (1 + TaxRate) AS TotalPrice
FROM Sales.OrderLines
ORDER BY OrderLineID DESC;
