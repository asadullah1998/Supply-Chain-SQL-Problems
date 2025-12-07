--Identify suppliers with a significant increase or decrease in shipment values compared to the
--previous year.

WITH SupplierSales AS (
    SELECT 
        vpmcd.Manufacturer AS Supplier,
        YEAR(oh.ShipDate) AS ShipYear,
        SUM(od.LineTotal) AS TotalShipmentValue
    FROM SalesLT.SalesOrderDetail od
    JOIN SalesLT.SalesOrderHeader oh 
        ON od.SalesOrderID = oh.SalesOrderID
    JOIN SalesLT.Product p
        ON od.ProductID = p.ProductID
    JOIN SalesLT.ProductModel pm
        ON p.ProductModelID = pm.ProductModelID
    JOIN SalesLT.vProductModelCatalogDescription vpmcd
        ON pm.ProductModelID = vpmcd.ProductModelID
    WHERE oh.ShipDate IS NOT NULL
    GROUP BY vpmcd.Manufacturer, YEAR(oh.ShipDate)
),
YoYComparison AS (
    SELECT 
        cur.Supplier,
        cur.ShipYear,
        cur.TotalShipmentValue,
        prev.TotalShipmentValue AS PrevYearShipmentValue,
        (cur.TotalShipmentValue - ISNULL(prev.TotalShipmentValue,0)) AS Difference,
        CASE 
            WHEN prev.TotalShipmentValue = 0 THEN NULL
            ELSE ROUND(
                ( (cur.TotalShipmentValue - prev.TotalShipmentValue) * 100.0 ) / prev.TotalShipmentValue, 
                2
            )
        END AS YoY_PercentChange
    FROM SupplierSales cur
    LEFT JOIN SupplierSales prev
        ON cur.Supplier = prev.Supplier
       AND cur.ShipYear = prev.ShipYear + 1
)
SELECT *
FROM YoYComparison
ORDER BY YoY_PercentChange DESC;

--Since we have a light database, which only has one year data hence the nulls

