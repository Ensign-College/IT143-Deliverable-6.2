
-- Step 6: Compare the function with the ad hoc query

USE EC_IT143_DA;
GO

SELECT
    ContactName,
    RIGHT(
        LTRIM(RTRIM(ContactName)),
        CHARINDEX(' ', REVERSE(LTRIM(RTRIM(ContactName))) + ' ') - 1
    ) AS AdHocLastName,
    dbo.fn_GetLastName(ContactName) AS FunctionLastName
FROM dbo.t_w3_schools_customers;
GO
