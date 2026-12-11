
-- Step 3: Test the logic with an ad hoc query

USE EC_IT143_DA;
GO

SELECT
    ContactName,
    RIGHT(
        LTRIM(RTRIM(ContactName)),
        CHARINDEX(' ', REVERSE(LTRIM(RTRIM(ContactName))) + ' ') - 1
    ) AS LastName
FROM dbo.t_w3_schools_customers;
GO
