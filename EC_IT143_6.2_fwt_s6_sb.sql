
-- Step 6: Final verification
-- Display both audit columns to verify
-- that the triggers record the modification date
-- and the SQL Server user.

USE EC_IT143_DA;
GO

SELECT TOP 10
    CustomerID,
    ContactName,
    LastModifiedDate,
    LastModifiedBy
FROM dbo.t_w3_schools_customers
ORDER BY LastModifiedDate DESC;
GO
