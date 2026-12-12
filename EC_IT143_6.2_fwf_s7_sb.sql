
USE EC_IT143_DA;
GO

;WITH Comparison AS
(
    SELECT
        CustomerID,

        LEFT(
            LTRIM(RTRIM(ContactName)),
            CHARINDEX(' ', LTRIM(RTRIM(ContactName)) + ' ') - 1
        ) AS AdHocResult,

        dbo.fn_GetFirstName(ContactName) AS UDFResult

    FROM dbo.t_w3_schools_customers
)
SELECT *
FROM Comparison
WHERE ISNULL(AdHocResult, '<<NULL>>')
   <> ISNULL(UDFResult, '<<NULL>>');
GO

-- Expected result: 0 rows.
