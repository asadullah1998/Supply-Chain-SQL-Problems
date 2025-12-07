--Implement a stored procedure to update shipment records, allowing adjustments based on factors like shipping delays.

select top 10 *
from SalesLT.SalesOrderHeader

--select distinct status 
--from SalesLT.SalesOrderHeader

--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
CREATE PROCEDURE SalesLT.UpdateShipmentDelay
    @SalesOrderID INT,
    @DelayDays INT,
    @NewStatus TINYINT = NULL   -- Optional: if you want to update status
AS
BEGIN
    SET NOCOUNT ON;

    -- Update shipment record
    UPDATE SalesLT.SalesOrderHeader
    SET 
        ShipDate = DATEADD(DAY, @DelayDays, ShipDate),
        Status = ISNULL(@NewStatus, Status),
        ModifiedDate = GETDATE()
    WHERE SalesOrderID = @SalesOrderID;

    -- Return info
    SELECT 
        SalesOrderID,
        OrderDate,
        DueDate,
        ShipDate,
        Status,
        ModifiedDate
    FROM SalesLT.SalesOrderHeader
    WHERE SalesOrderID = @SalesOrderID;
END;
GO

--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
-- Add 3 days delay to order 71774, and mark as delayed (status = 3)
EXEC SalesLT.UpdateShipmentDelay 
    @SalesOrderID = 71774, 
    @DelayDays = 3, 
    @NewStatus = 3;
