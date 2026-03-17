SELECT 
    StockItemName, 
    [Size],
    UnitPrice
FROM Warehouse.StockItems
WHERE UnitPrice > 15
    AND [Size] IN ('L', 'M', 'S')
ORDER BY [Size] ASC;


SELECT
    StockItemID,
    StockItemName,
    [Size],
    Barcode
FROM Warehouse.StockItems
WHERE [Size] IS NOT NULL
    AND Barcode IS NOT NULL
ORDER BY StockItemName ASC;

SELECT
    OrderID,
    CustomerID,
    OrderDate
FROM Sales.Orders
WHERE OrderDate BETWEEN '2015-12-20' AND '2015-12-31'
    AND CustomerID LIKE '5_0'
ORDER BY CustomerID ASC;

SELECT
    CustomerName,
    AccountOpenedDate,
    CreditLimit,
    WebsiteURL
FROM Sales.Customers
WHERE CreditLimit BETWEEN 2000 AND 4000
    AND AccountOpenedDate >= '2014-01-01'
    AND AccountOpenedDate < '2015-01-01'
ORDER BY CreditLimit DESC, AccountOpenedDate ASC;

SELECT
    OrderLineID,
    OrderID,
    Quantity,
    UnitPrice,
    Quantity * UnitPrice * (1 + TaxRate / 100.0) AS TotalPrice
FROM Sales.OrderLines
WHERE Quantity * UnitPrice * (1 + TaxRate / 100.0) > 500
    AND OrderID % 100 = 69 OR OrderID % 100 = 79
ORDER BY TotalPrice DESC;

SELECT A.OrderID
FROM Sales.Orders AS A
INNER JOIN Sales.OrderLines AS B
    ON A.OrderID = B.OrderID
WHERE A.OrderDate >= '2016-01-01'
    AND A.OrderDate < '2016-02-01'
GROUP BY A.OrderID
HAVING SUM(B.Quantity * B.UnitPrice * (1 + B.TaxRate / 100.0)) >= 5000
ORDER BY A.OrderID;


SELECT
    PhoneNumber AS ContactInfo
FROM Purchasing.Suppliers
WHERE WebsiteURL IS NOT NULL
    AND (PostalPostalCode IN ('98253', '40351', '64847')
         OR PostalPostalCode LIKE '5%')
UNION
SELECT
    PhoneNumber
FROM Sales.Customers
WHERE CustomerCategoryID IN (3, 7)
    AND CreditLimit >= 2000.0;
