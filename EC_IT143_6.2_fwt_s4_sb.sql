
-- Step 4: Create the Last Modified By trigger

USE EC_IT143_DA;
GO

CREATE OR ALTER TRIGGER dbo.trg_Customers_LastModifiedBy
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Prevent recursive trigger execution.
    IF TRIGGER_NESTLEVEL() > 1
        RETURN;

    UPDATE c
    SET LastModifiedBy = SUSER_NAME()
    FROM dbo.t_w3_schools_customers AS c
    INNER JOIN inserted AS i
        ON c.CustomerID = i.CustomerID;
END;
GO
