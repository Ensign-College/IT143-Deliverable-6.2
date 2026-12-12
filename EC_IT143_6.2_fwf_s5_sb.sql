
USE EC_IT143_DA;
GO

CREATE OR ALTER FUNCTION dbo.fn_GetFirstName
(
    @ContactName NVARCHAR(100)
)
RETURNS NVARCHAR(100)
AS
BEGIN
    DECLARE @CleanName NVARCHAR(100);

    SET @CleanName = LTRIM(RTRIM(@ContactName));

    IF @CleanName IS NULL OR @CleanName = ''
        RETURN NULL;

    RETURN LEFT(
        @CleanName,
        CHARINDEX(' ', @CleanName + ' ') - 1
    );
END;
GO

-- Test the function.
SELECT dbo.fn_GetFirstName('Nancy Davolio') AS FirstName;
GO
