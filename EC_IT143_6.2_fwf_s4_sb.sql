
-- Step 4: Create the user-defined function

USE EC_IT143_DA;
GO

CREATE OR ALTER FUNCTION dbo.fn_GetLastName
(
    @ContactName VARCHAR(100)
)
RETURNS VARCHAR(100)
AS
BEGIN
    DECLARE @CleanName VARCHAR(100);

    SET @CleanName = LTRIM(RTRIM(@ContactName));

    IF @CleanName IS NULL OR @CleanName = ''
        RETURN NULL;

    RETURN RIGHT(
        @CleanName,
        CHARINDEX(' ', REVERSE(@CleanName) + ' ') - 1
    );
END;
GO
