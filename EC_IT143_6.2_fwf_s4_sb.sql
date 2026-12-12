
USE EC_IT143_DA;
GO

/*
Research:
LEFT extracts characters from the left side of a string.
CHARINDEX finds the position of a character.

References:
https://learn.microsoft.com/en-us/sql/t-sql/functions/left-transact-sql
https://learn.microsoft.com/en-us/sql/t-sql/functions/charindex-transact-sql
*/

SELECT
    ContactName,
    LEFT(
        LTRIM(RTRIM(ContactName)),
        CHARINDEX(' ', LTRIM(RTRIM(ContactName)) + ' ') - 1
    ) AS FirstName
FROM dbo.t_w3_schools_customers;
GO
