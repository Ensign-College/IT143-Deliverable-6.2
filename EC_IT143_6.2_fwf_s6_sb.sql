
USE EC_IT143_DA;
GO

SELECT
    CustomerID,
    ContactName,

    LEFT(
        LTRIM(RTRIM(ContactName)),
        CHARINDEX(' ', LTRIM(RTRIM(ContactName)) + ' ') - 1
    ) AS AdHocResult,

    dbo.fn_GetFirstName(ContactName) AS UDFResult

FROM dbo.t_w3_schools_customers
ORDER BY CustomerID;
GO
