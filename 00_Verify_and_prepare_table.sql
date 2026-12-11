
-- IT143 - Deliverable 6.2
-- Verify and prepare the customer table

USE EC_IT143_DA;
GO

-- Check whether the customer table exists.
IF OBJECT_ID('dbo.t_w3_schools_customers', 'U') IS NULL
BEGIN
    -- Check whether the source view exists.
    IF OBJECT_ID('dbo.v_w3_schools_customers', 'V') IS NULL
    BEGIN
        THROW 50001,
        'The source view dbo.v_w3_schools_customers does not exist.',
        1;
    END;

    -- Create the customer table from the source view.
    SELECT *
    INTO dbo.t_w3_schools_customers
    FROM dbo.v_w3_schools_customers;
END;
GO

-- Verify the table and display sample records.
SELECT TOP 10 *
FROM dbo.t_w3_schools_customers;
GO
