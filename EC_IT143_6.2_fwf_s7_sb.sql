
-- Step 7: Test the function with no matching records

USE EC_IT143_DA;
GO

SELECT
    CustomerID,
    ContactName,
    dbo.fn_GetLastName(ContactName) AS LastName
FROM dbo.t_w3_schools_customers
WHERE 1 = 0;
GO
