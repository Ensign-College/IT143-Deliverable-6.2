-
-- Step 3: Prepare the table
-- Add a column to store the modifying SQL Server user.

USE EC_IT143_DA;
GO

IF COL_LENGTH('dbo.t_w3_schools_customers', 'LastModifiedBy') IS NULL
BEGIN
    ALTER TABLE dbo.t_w3_schools_customers
    ADD LastModifiedBy SYSNAME NULL;
END;
GO

SELECT CustomerID, ContactName, LastModifiedBy
FROM dbo.t_w3_schools_customers;
GO
