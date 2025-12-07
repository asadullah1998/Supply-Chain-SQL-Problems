--Design a view that provides a consolidated summary of shipment and product performance,
--including total quantities, average shipping times, and shipment patterns.

Alter VIEW SalesLT.vShipmentAndProductPerformance
AS
SELECT 
  
    DATEPART(YEAR, oh.ShipDate) AS ShipYear,
    DATEPART(MONTH, oh.ShipDate) AS ShipMonth,
  
  pc.Name AS ProductCategory,
    p.ProductID,
    p.Name AS ProductName,

    SUM(od.OrderQty) AS TotalQuantityShipped,

    COUNT(DISTINCT od.SalesOrderID) AS TotalShipments,

    AVG(DATEDIFF(DAY, oh.OrderDate, oh.ShipDate)) AS AvgShippingDays
  

FROM SalesLT.SalesOrderDetail od
JOIN SalesLT.SalesOrderHeader oh 
    ON od.SalesOrderID = oh.SalesOrderID
JOIN SalesLT.Product p
    ON od.ProductID = p.ProductID
JOIN SalesLT.ProductCategory pc
    ON p.ProductCategoryID = pc.ProductCategoryID
WHERE oh.ShipDate IS NOT NULL
GROUP BY 
    pc.Name, 
    p.ProductID, 
    p.Name,
    DATEPART(YEAR, oh.ShipDate),
    DATEPART(MONTH, oh.ShipDate);
GO




SELECT * 
FROM SalesLT.vShipmentAndProductPerformance
ORDER BY ProductCategory, ShipYear, ShipMonth;
