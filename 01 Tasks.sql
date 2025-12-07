--Write a query to find the total quantity shipped for each product category.
SELECT 
    pc.Name AS ProductCategory,
    SUM(sod.OrderQty) AS TotalQuantityShipped
FROM SalesLT.SalesOrderDetail sod
            JOIN SalesLT.SalesOrderHeader soh 
                ON sod.SalesOrderID = soh.SalesOrderID
            JOIN SalesLT.Product p 
                ON sod.ProductID = p.ProductID
            JOIN SalesLT.ProductCategory pc 
                ON p.ProductCategoryID = pc.ProductCategoryID
WHERE soh.ShipDate IS NOT NULL   -- ensure order has shipped
GROUP BY pc.Name
ORDER BY TotalQuantityShipped DESC;



--Identify warehouses with the most efficient shipping processes based on average shipping times.
SELECT 
    soh.ShipMethod AS WarehouseOrShipMethod,
    AVG(DATEDIFF(DAY, soh.OrderDate, soh.ShipDate)) AS AvgShippingDays,
    COUNT(*) AS TotalOrders
FROM SalesLT.SalesOrderHeader soh
WHERE soh.ShipDate IS NOT NULL
GROUP BY soh.ShipMethod
ORDER BY AvgShippingDays ASC;  -- most efficient first


--Retrieve the top 5 products with the highest total shipment quantities.
SELECT TOP 5 
    p.Name AS ProductName,
    SUM(sod.OrderQty) AS TotalQuantityShipped
FROM SalesLT.SalesOrderDetail sod
JOIN SalesLT.Product p 
    ON sod.ProductID = p.ProductID
GROUP BY p.Name
ORDER BY TotalQuantityShipped DESC;

--Create a report that shows the distribution of shipment values for each product category.
SELECT 
    pc.Name AS ProductCategory,
    SUM(sod.OrderQty * sod.UnitPrice * (1 - sod.UnitPriceDiscount)) AS TotalShipmentValue,
    COUNT(*) AS NumberOfShipments,
    AVG(sod.OrderQty * sod.UnitPrice * (1 - sod.UnitPriceDiscount)) AS AvgShipmentValue,
    MIN(sod.OrderQty * sod.UnitPrice * (1 - sod.UnitPriceDiscount)) AS MinShipmentValue,
    MAX(sod.OrderQty * sod.UnitPrice * (1 - sod.UnitPriceDiscount)) AS MaxShipmentValue
FROM SalesLT.SalesOrderDetail sod
JOIN SalesLT.Product p 
    ON sod.ProductID = p.ProductID
JOIN SalesLT.ProductCategory pc
    ON p.ProductCategoryID = pc.ProductCategoryID
GROUP BY pc.Name
ORDER BY TotalShipmentValue DESC;


