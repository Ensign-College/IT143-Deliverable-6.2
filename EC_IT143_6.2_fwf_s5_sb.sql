
-- Step 5: Test the function

USE EC_IT143_DA;
GO

SELECT
    ContactName,
    dbo.fn_GetLastName(ContactName) AS LastName
FROM dbo.t_w3_schools_customers;
GO
